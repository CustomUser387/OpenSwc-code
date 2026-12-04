//! Wire codecs for the two transports identified in the original binary:
//! Bedrock/RakNet (UDP 19132) and the Java Edition bridge (TCP 25565).
//!
//! The original strings mention `RakNet`, `LAN RakNet magic`, `MCPE`,
//! `createProtocol015Login`, `Java18817LegacyJavaPackets`, `Java340 chunk packet
//! length` and `Unsupported Java protocol`. These codecs are the first step of
//! P3 in `docs/ENGINE_PLAN.md`: they are pure functions, so they are tested on
//! the host before any Android socket is opened.

use std::collections::{BTreeMap, VecDeque};
use std::fmt;
use std::io::{Read, Write};
use std::net::{IpAddr, SocketAddr, TcpStream, ToSocketAddrs, UdpSocket};
use std::sync::atomic::{AtomicI32, AtomicU64, Ordering};
use std::sync::mpsc::{self, Receiver, Sender};
use std::sync::{Arc, Mutex};
use std::time::{Duration, Instant, SystemTime, UNIX_EPOCH};

use crate::java_protocol as jp;
use crate::save::WorldChunk;
use megacraft_worldgen::blocks::block_of;

/// Fixed RakNet offline-message magic, shared by every Bedrock version.
pub const RAKNET_MAGIC: [u8; 16] = [
    0x00, 0xff, 0xff, 0x00, 0xfe, 0xfe, 0xfe, 0xfe, 0xfd, 0xfd, 0xfd, 0xfd, 0x12, 0x34, 0x56, 0x78,
];

/// Java protocol numbers recovered from the original strings.
pub const JAVA_PROTOCOL_1_7_3: i32 = 4;
pub const JAVA_PROTOCOL_1_8_8: i32 = 47;
pub const JAVA_PROTOCOL_1_12_2: i32 = 340;

/// A server address selected by `g.worlds.enter`. Port 25565 is treated as the
/// Java bridge; every other port uses Bedrock/RakNet (default 19132).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct NetworkSession {
    pub host: String,
    pub port: u16,
    pub java: bool,
    pub protocol: i32,
    /// Player name sent in Java `Login Start`. Defaults to the recovered
    /// launcher value and can be overridden by the `player_name` setting.
    pub username: String,
}

static TARGET: Mutex<Option<NetworkSession>> = Mutex::new(None);

pub fn parse_address(value: &str) -> Result<NetworkSession, NetworkError> {
    let (host, port) = match value.rsplit_once(':') {
        Some((host, port)) => (host, port.parse::<u16>().map_err(|_| NetworkError::InvalidUtf8)?),
        None => (value, 19132),
    };
    if host.is_empty() {
        return Err(NetworkError::InvalidUtf8);
    }
    let java = port == 25565;
    let username = crate::settings::get("player_name")
        .and_then(|value| value.as_str().map(str::to_owned))
        .filter(|name| !name.is_empty() && name.len() <= 16)
        .unwrap_or_else(|| "Steve".to_owned());
    Ok(NetworkSession {
        host: host.to_owned(),
        port,
        java,
        protocol: if java { JAVA_PROTOCOL_1_12_2 } else { 0 },
        username,
    })
}

pub fn set_target(session: NetworkSession) {
    if let Ok(mut target) = TARGET.lock() {
        *target = Some(session);
    }
}

pub fn current_target() -> Option<NetworkSession> {
    TARGET.lock().ok().and_then(|target| target.clone())
}

/// Return to a local world: later `g.world.getDimension()` calls must not keep
/// reporting the online session that was just left.
pub fn clear_target() {
    if let Ok(mut target) = TARGET.lock() {
        *target = None;
    }
}

/// Connection state of the server selected by `g.worlds.enter`. Sockets are
/// owned by a worker thread; only small snapshots cross back to the renderer
/// thread, which emits Lua events so the VM is never touched off-thread.
#[allow(dead_code)] // `Idle` is the logical state when `session_info()` is None.
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum SessionPhase {
    Idle,
    Connecting,
    Online,
    Failed,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct SessionInfo {
    pub host: String,
    pub port: u16,
    pub phase: SessionPhase,
    pub server_id: String,
    pub latency_ms: u64,
    pub error: String,
}

/// One thread-safe notification from the live network worker. `renderer::pump_network`
/// drains these on the Lua-owning thread and maps each one to a recovered event.
#[derive(Debug, Clone, PartialEq)]
pub enum PlayEvent {
    Status(SessionInfo),
    Chat {
        sender: String,
        message: String,
    },
    LocalPlayer {
        entity_id: i64,
    },
    PlayerJoin {
        name: String,
        entity_id: i64,
    },
    PlayerLeave {
        name: String,
    },
    /// A complete protocol-340 chunk column was stored; the renderer remeshes
    /// just this column when it drains the event.
    Chunk {
        x: i32,
        z: i32,
    },
    ChunkUnload {
        x: i32,
        z: i32,
    },
    BlockChange {
        x: i32,
        y: i32,
        z: i32,
        state: u16,
    },
    /// A tile-entity NBT payload was stored and can be read with
    /// `world.getBlockEntity`.
    BlockEntity {
        x: i32,
        y: i32,
        z: i32,
        id: String,
    },
    EntitySpawn {
        id: i64,
        kind: String,
        x: f64,
        y: f64,
        z: f64,
    },
    EntityMove {
        id: i64,
        x: f64,
        y: f64,
        z: f64,
        yaw: Option<f32>,
        pitch: Option<f32>,
    },
    EntityRemove {
        id: i64,
    },
    PlayerPosition {
        x: f64,
        y: f64,
        z: f64,
        yaw: f32,
        pitch: f32,
        teleport_id: i32,
    },
    TimeUpdate {
        world_age: i64,
        time_of_day: i64,
    },
    HealthUpdate {
        health: f32,
        food: i32,
        saturation: f32,
    },
    Respawn {
        dimension: i32,
        difficulty: u8,
        gamemode: u8,
        level_type: String,
    },
    HeldItemChange {
        slot: i8,
    },
    ExperienceUpdate {
        experience_bar: f32,
        level: i32,
        total_experience: i32,
    },
    EntityStatus {
        entity_id: i32,
        status: i8,
    },
    GameState {
        reason: u8,
        value: f32,
    },
    EntityHeadRotation {
        entity_id: i32,
        head_yaw: f32,
    },
    EntityAttach {
        entity_id: i32,
        vehicle_id: i32,
        leash: bool,
    },
    EntityPassengers {
        vehicle_id: i32,
        passengers: Vec<i32>,
    },
    EntityAnimation {
        entity_id: i32,
        animation: u8,
    },
    EntityVelocity {
        entity_id: i32,
        velocity: [f64; 3],
    },
    CollectItem {
        collected_entity_id: i32,
        collector_entity_id: i32,
        count: i32,
    },
    EntityEquipment {
        entity_id: i32,
        slot: i32,
        item: Option<(i16, u8, i16)>,
    },
    EntityEffect {
        entity_id: i32,
        effect_id: i8,
        amplifier: i8,
        duration: i32,
        show_particles: bool,
    },
    RemoveEntityEffect {
        entity_id: i32,
        effect_id: i8,
    },
    NamedSound {
        name: String,
        category: i32,
        x: f64,
        y: f64,
        z: f64,
        volume: f32,
        pitch: f32,
    },
    SoundEffect {
        sound_id: i32,
        category: i32,
        x: f64,
        y: f64,
        z: f64,
        volume: f32,
        pitch: f32,
    },
    UseBed {
        entity_id: i32,
        x: i32,
        y: i32,
        z: i32,
    },
    Camera {
        camera_id: i32,
    },
    SetCooldown {
        item_id: i32,
        ticks: i32,
    },
    PlayerListHeader {
        header: String,
        footer: String,
    },
    CombatEvent {
        event: i32,
        duration: i32,
        player_id: i32,
        entity_id: i32,
        message: String,
    },
    Title {
        action: i32,
        text: String,
        fade_in: i32,
        stay: i32,
        fade_out: i32,
    },
    WorldBorder {
        action: i32,
        x: f64,
        z: f64,
        old_radius: f64,
        new_radius: f64,
        speed: i64,
        portal_teleport_boundary: i32,
        warning_time: i32,
        warning_blocks: i32,
    },
    OpenWindow {
        window_id: u8,
        inventory_type: String,
        title: String,
        slot_count: u8,
    },
    CloseWindow {
        window_id: u8,
    },
    SetSlot {
        window_id: i8,
        slot: i16,
        item: Option<(i16, u8, i16)>,
    },
    WindowItems {
        window_id: u8,
        count: usize,
    },
    WindowProperty {
        window_id: u8,
        property: i16,
        value: i16,
    },
    ConfirmTransaction {
        window_id: i8,
        action: i16,
        accepted: bool,
    },
    BlockAction {
        x: i32,
        y: i32,
        z: i32,
        byte1: u8,
        byte2: u8,
        block_id: i32,
    },
    BlockBreakAnimation {
        entity_id: i32,
        x: i32,
        y: i32,
        z: i32,
        stage: i8,
    },
    WorldEvent {
        effect_id: i32,
        x: i32,
        y: i32,
        z: i32,
        data: i32,
        global: bool,
    },
    Explosion {
        x: f32,
        y: f32,
        z: f32,
        strength: f32,
        records: usize,
        motion: [f32; 3],
    },
    BossBar {
        uuid: String,
        action: i32,
        title: String,
        health: f32,
        color: i32,
        division: i32,
        flags: u8,
    },
    Particle {
        particle_id: i32,
        long_distance: bool,
        x: f32,
        y: f32,
        z: f32,
        count: i32,
    },
    EntityProperties {
        entity_id: i32,
        properties: usize,
        modifiers: usize,
    },
    VehicleMove {
        x: f64,
        y: f64,
        z: f64,
        yaw: f32,
        pitch: f32,
    },
    Disconnect {
        reason: String,
    },
}

impl PlayEvent {
    fn status(info: &SessionInfo) -> Self {
        Self::Status(info.clone())
    }
}

#[derive(Debug, Clone)]
enum OutboundMessage {
    Chat(String),
    KeepAlive(i64),
    TeleportConfirm(i32),
    PlayerPosition {
        x: f64,
        eye_y: f64,
        z: f64,
        yaw: f32,
        pitch: f32,
        on_ground: bool,
    },
}

#[derive(Debug, Clone, PartialEq)]
pub struct RemoteEntity {
    pub id: i64,
    pub kind: String,
    pub x: f64,
    pub y: f64,
    pub z: f64,
    pub yaw: f32,
    pub pitch: f32,
}

#[derive(Default)]
struct PlayerState {
    entity_id: Option<i64>,
    players: BTreeMap<String, i64>,
}

struct SessionSlot {
    generation: u64,
    info: SessionInfo,
}

static SESSION: Mutex<Option<SessionSlot>> = Mutex::new(None);
static EVENTS: Mutex<VecDeque<PlayEvent>> = Mutex::new(VecDeque::new());
static OUTBOUND: Mutex<Option<Sender<OutboundMessage>>> = Mutex::new(None);
static PLAYERS: Mutex<PlayerState> = Mutex::new(PlayerState {
    entity_id: None,
    players: BTreeMap::new(),
});
/// Server-authored chunk columns keyed by `(chunk x, chunk z)`. Arc keeps event
/// delivery cheap: the worker stores once, the renderer borrows for meshing.
static REMOTE_CHUNKS: Mutex<BTreeMap<(i32, i32), Arc<WorldChunk>>> = Mutex::new(BTreeMap::new());
static REMOTE_ENTITIES: Mutex<BTreeMap<i64, RemoteEntity>> = Mutex::new(BTreeMap::new());
static REMOTE_POSITION: Mutex<Option<(f64, f64, f64, f32, f32)>> = Mutex::new(None);
static DIMENSION: AtomicI32 = AtomicI32::new(0);
static GENERATION: AtomicU64 = AtomicU64::new(0);
#[cfg(test)]
pub static NETWORK_TEST_LOCK: Mutex<()> = Mutex::new(());

/// Begin a non-blocking login followed by a live play session. The worker owns
/// the TCP/UDP socket until the session is cleared; chat and state changes are
/// queued for the renderer instead of touching Lua off-thread.
pub fn start_session(session: &NetworkSession) {
    clear_session();
    let generation = GENERATION.load(Ordering::SeqCst);
    let info = SessionInfo {
        host: session.host.clone(),
        port: session.port,
        phase: SessionPhase::Connecting,
        server_id: String::new(),
        latency_ms: 0,
        error: String::new(),
    };
    let (sender, receiver) = mpsc::channel();
    if let Ok(mut slot) = SESSION.lock() {
        *slot = Some(SessionSlot { generation, info: info.clone() });
    }
    if let Ok(mut outbound) = OUTBOUND.lock() {
        *outbound = Some(sender);
    }
    if let Ok(mut players) = PLAYERS.lock() {
        *players = PlayerState::default();
    }
    clear_remote_world();
    publish(generation, PlayEvent::status(&info));

    let worker = session.clone();
    std::thread::spawn(move || {
        let result = if worker.java {
            java_play_session(&worker, generation, receiver)
        } else {
            bedrock_play_session(&worker, generation, receiver)
        };
        if let Err(error) = result {
            let failed = SessionInfo {
                host: worker.host.clone(),
                port: worker.port,
                phase: SessionPhase::Failed,
                server_id: String::new(),
                latency_ms: 0,
                error: error.clone(),
            };
            publish(generation, PlayEvent::status(&failed));
            publish(generation, PlayEvent::Disconnect { reason: error });
        }
    });
}

pub fn clear_session() {
    GENERATION.fetch_add(1, Ordering::SeqCst);
    if let Ok(mut slot) = SESSION.lock() {
        *slot = None;
    }
    if let Ok(mut outbound) = OUTBOUND.lock() {
        *outbound = None;
    }
    if let Ok(mut events) = EVENTS.lock() {
        events.clear();
    }
    if let Ok(mut players) = PLAYERS.lock() {
        *players = PlayerState::default();
    }
    clear_remote_world();
}

pub fn session_info() -> Option<SessionInfo> {
    SESSION.lock().ok()?.as_ref().map(|slot| slot.info.clone())
}

/// Drain all queued worker notifications. Called from the render loop so Lua
/// listeners run on the thread that owns the VM.
pub fn drain_events() -> Vec<PlayEvent> {
    EVENTS
        .lock()
        .map(|mut events| events.drain(..).collect())
        .unwrap_or_default()
}

fn publish(generation: u64, event: PlayEvent) {
    let current = SESSION.lock().ok().and_then(|guard| {
        guard.as_ref().filter(|slot| slot.generation == generation).map(|slot| slot.info.clone())
    });
    if current.is_none() {
        return;
    }
    if let PlayEvent::Status(ref next) = event {
        if let Ok(mut guard) = SESSION.lock() {
            if let Some(slot) = guard.as_mut().filter(|slot| slot.generation == generation) {
                slot.info = next.clone();
            }
        }
    }
    if let Ok(mut events) = EVENTS.lock() {
        events.push_back(event);
    }
}

/// Queue an outbound chat line for the live session. Returns `false` when no
/// live worker owns the channel (local worlds and offline play).
pub fn send_chat(text: &str) -> bool {
    let sender = OUTBOUND.lock().ok().and_then(|guard| guard.clone());
    let Some(sender) = sender else { return false };
    if text.is_empty() {
        return false;
    }
    sender.send(OutboundMessage::Chat(text.to_owned())).is_ok()
}

pub fn entity_id() -> Option<i64> {
    PLAYERS.lock().ok()?.entity_id
}

pub fn online_players() -> Vec<(String, i64)> {
    PLAYERS
        .lock()
        .ok()
        .map(|players| players.players.iter().map(|(name, id)| (name.clone(), *id)).collect())
        .unwrap_or_default()
}

fn set_entity_id(generation: u64, id: i64) {
    publish(generation, PlayEvent::LocalPlayer { entity_id: id });
    if let Ok(mut players) = PLAYERS.lock() {
        players.entity_id = Some(id);
    }
}

fn add_player(generation: u64, name: &str, id: i64) {
    let mut is_new = false;
    if let Ok(mut players) = PLAYERS.lock() {
        is_new = players.players.insert(name.to_owned(), id).is_none();
    }
    if is_new && !name.is_empty() {
        publish(generation, PlayEvent::PlayerJoin { name: name.to_owned(), entity_id: id });
    }
}

fn remove_player(generation: u64, name: &str) {
    let removed = PLAYERS.lock().ok().and_then(|mut players| players.players.remove(name));
    if removed.is_some() {
        publish(generation, PlayEvent::PlayerLeave { name: name.to_owned() });
    }
}

/// Discard all server-authored world state when a session ends. Generated
/// terrain remains available as the fallback for chunks we never received.
pub fn clear_remote_world() {
    if let Ok(mut chunks) = REMOTE_CHUNKS.lock() {
        chunks.clear();
    }
    if let Ok(mut entities) = REMOTE_ENTITIES.lock() {
        entities.clear();
    }
    if let Ok(mut position) = REMOTE_POSITION.lock() {
        *position = None;
    }
    crate::save::clear_block_entities();
    DIMENSION.store(0, Ordering::SeqCst);
}

pub fn remote_chunk(x: i32, z: i32) -> Option<Arc<WorldChunk>> {
    REMOTE_CHUNKS.lock().ok()?.get(&(x, z)).cloned()
}

pub fn remote_entities() -> Vec<RemoteEntity> {
    REMOTE_ENTITIES
        .lock()
        .map(|entities| entities.values().cloned().collect())
        .unwrap_or_default()
}

pub fn local_position() -> Option<(f64, f64, f64, f32, f32)> {
    REMOTE_POSITION.lock().ok()?.clone()
}

/// Block state at world-space coordinates from a server-authored column.
/// Returns `None` when that column has not arrived yet.
pub fn remote_block_parts(x: i32, y: i32, z: i32) -> Option<(u16, u16)> {
    let chunk = remote_chunk(x.div_euclid(16), z.div_euclid(16))?;
    Some(chunk.block_parts(x.rem_euclid(16), y, z.rem_euclid(16)))
}

/// Sky/block light at world-space coordinates from a server-authored column.
pub fn remote_light(x: i32, y: i32, z: i32) -> Option<(u8, u8)> {
    let chunk = remote_chunk(x.div_euclid(16), z.div_euclid(16))?;
    Some(chunk.light_at(x.rem_euclid(16), y, z.rem_euclid(16)))
}

pub fn remote_chunk_count() -> usize {
    REMOTE_CHUNKS.lock().map(|chunks| chunks.len()).unwrap_or(0)
}

/// Top solid block of a server chunk at world-space x/z, for online collision.
/// Returns `None` where the server has not sent that column yet.
pub fn remote_surface_height(world_x: f64, world_z: f64) -> Option<f32> {
    let chunk_x = world_x.floor() as i32;
    let chunk_z = world_z.floor() as i32;
    let key = (chunk_x.div_euclid(16), chunk_z.div_euclid(16));
    let chunks = REMOTE_CHUNKS.lock().ok()?;
    let chunk = chunks.get(&key)?;
    let local_x = chunk_x.rem_euclid(16);
    let local_z = chunk_z.rem_euclid(16);
    for y in (0..256i32).rev() {
        if block_of(chunk.get_block(local_x, y, local_z)) != 0 {
            return Some((y + 1) as f32);
        }
    }
    Some(0.0)
}

/// Queue a player movement update for the Java worker. Returns `false` when
/// the session is local or has ended.
pub fn send_player_position(
    x: f64,
    eye_y: f64,
    z: f64,
    yaw: f32,
    pitch: f32,
    on_ground: bool,
) -> bool {
    let sender = OUTBOUND.lock().ok().and_then(|guard| guard.clone());
    let Some(sender) = sender else { return false };
    sender
        .send(OutboundMessage::PlayerPosition { x, eye_y, z, yaw, pitch, on_ground })
        .is_ok()
}

fn store_remote_chunk(
    generation: u64,
    chunk: WorldChunk,
    block_entities: Vec<(i32, i32, i32, crate::save::Nbt)>,
) {
    let x = chunk.x;
    let z = chunk.z;
    if let Ok(mut chunks) = REMOTE_CHUNKS.lock() {
        chunks.insert((x, z), Arc::new(chunk));
    }
    crate::save::clear_block_entities_in_chunk(x, z);
    for (entity_x, entity_y, entity_z, nbt) in block_entities {
        let id = nbt
            .get("id")
            .and_then(crate::save::Nbt::as_str)
            .unwrap_or("unknown")
            .to_owned();
        crate::save::set_block_entity(entity_x, entity_y, entity_z, nbt);
        publish(
            generation,
            PlayEvent::BlockEntity { x: entity_x, y: entity_y, z: entity_z, id },
        );
    }
    publish(generation, PlayEvent::Chunk { x, z });
}

fn apply_block_change(generation: u64, change: jp::BlockChange) {
    // Replacing a block invalidates any tile entity that used to occupy it.
    crate::save::remove_block_entity(change.x, change.y, change.z);
    let chunk_x = change.x.div_euclid(16);
    let chunk_z = change.z.div_euclid(16);
    let local_x = change.x.rem_euclid(16);
    let local_z = change.z.rem_euclid(16);
    let mut rebuilt = false;
    if let Ok(mut chunks) = REMOTE_CHUNKS.lock() {
        if let Some(chunk) = chunks.get_mut(&(chunk_x, chunk_z)) {
            let owned = Arc::make_mut(chunk);
            owned.set_block(local_x, change.y, local_z, change.state);
            let column = (local_z * 16 + local_x) as usize;
            owned.height_map[column] = (change.y + 1).max(0);
            rebuilt = true;
        }
    }
    if rebuilt {
        publish(generation, PlayEvent::Chunk { x: chunk_x, z: chunk_z });
    }
    publish(
        generation,
        PlayEvent::BlockChange { x: change.x, y: change.y, z: change.z, state: change.state },
    );
}

fn apply_multi_block_change(generation: u64, change: jp::MultiBlockChange) {
    let mut dirty = false;
    if let Ok(mut chunks) = REMOTE_CHUNKS.lock() {
        for item in change.changes {
            crate::save::remove_block_entity(item.x, item.y, item.z);
            if let Some(chunk) = chunks.get_mut(&(change.chunk_x, change.chunk_z)) {
                let owned = Arc::make_mut(chunk);
                owned.set_block(item.x.rem_euclid(16), item.y, item.z.rem_euclid(16), item.state);
                dirty = true;
            }
        }
    }
    if dirty {
        publish(generation, PlayEvent::Chunk { x: change.chunk_x, z: change.chunk_z });
    }
}

fn unload_remote_chunk(generation: u64, x: i32, z: i32) {
    if REMOTE_CHUNKS.lock().ok().and_then(|mut chunks| chunks.remove(&(x, z))).is_some() {
        crate::save::clear_block_entities_in_chunk(x, z);
        publish(generation, PlayEvent::ChunkUnload { x, z });
    }
}

fn spawn_remote_entity(generation: u64, spawned: jp::SpawnEntity) {
    let entity = RemoteEntity {
        id: spawned.id,
        kind: spawned.kind,
        x: spawned.x,
        y: spawned.y,
        z: spawned.z,
        yaw: spawned.yaw,
        pitch: spawned.pitch,
    };
    if let Ok(mut entities) = REMOTE_ENTITIES.lock() {
        entities.insert(entity.id, entity.clone());
    }
    publish(
        generation,
        PlayEvent::EntitySpawn { id: entity.id, kind: entity.kind, x: entity.x, y: entity.y, z: entity.z },
    );
}

fn move_remote_entity(generation: u64, movement: jp::EntityMove) {
    let updated = if let Ok(mut entities) = REMOTE_ENTITIES.lock() {
        entities.get_mut(&movement.id).map(|entity| {
            entity.x += movement.dx;
            entity.y += movement.dy;
            entity.z += movement.dz;
            if let Some(yaw) = movement.yaw { entity.yaw = yaw; }
            if let Some(pitch) = movement.pitch { entity.pitch = pitch; }
            (entity.x, entity.y, entity.z)
        })
    } else {
        None
    };
    if let Some((x, y, z)) = updated {
        publish(
            generation,
            PlayEvent::EntityMove { id: movement.id, x, y, z, yaw: movement.yaw, pitch: movement.pitch },
        );
    }
}

fn teleport_remote_entity(generation: u64, movement: jp::EntityTeleport) {
    let mut known = false;
    if let Ok(mut entities) = REMOTE_ENTITIES.lock() {
        if let Some(entity) = entities.get_mut(&movement.id) {
            entity.x = movement.x;
            entity.y = movement.y;
            entity.z = movement.z;
            entity.yaw = movement.yaw;
            entity.pitch = movement.pitch;
            known = true;
        }
    }
    if known {
        publish(
            generation,
            PlayEvent::EntityMove {
                id: movement.id,
                x: movement.x,
                y: movement.y,
                z: movement.z,
                yaw: Some(movement.yaw),
                pitch: Some(movement.pitch),
            },
        );
    }
}

fn destroy_remote_entities(generation: u64, ids: Vec<i64>) {
    for id in ids {
        let removed = REMOTE_ENTITIES.lock().ok().and_then(|mut entities| entities.remove(&id)).is_some();
        if removed {
            publish(generation, PlayEvent::EntityRemove { id });
        }
    }
}

fn set_local_position(generation: u64, position: jp::PlayerPosition) {
    if let Ok(mut current) = REMOTE_POSITION.lock() {
        *current = Some((position.x, position.y, position.z, position.yaw, position.pitch));
    }
    publish(
        generation,
        PlayEvent::PlayerPosition {
            x: position.x,
            y: position.y,
            z: position.z,
            yaw: position.yaw,
            pitch: position.pitch,
            teleport_id: position.teleport_id,
        },
    );
}

fn resolve(session: &NetworkSession) -> Result<SocketAddr, String> {
    (session.host.as_str(), session.port)
        .to_socket_addrs()
        .map_err(|e| e.to_string())?
        .next()
        .ok_or_else(|| "address did not resolve".to_owned())
}

struct BedrockConnection {
    socket: UdpSocket,
    peer: SocketAddr,
    server_id: String,
}

/// Complete the offline RakNet/Bedrock handshake and return the socket so the
/// play loop can keep using it. Signed chains and encryption are still not
/// implemented; this route is for clean-room/offline peers only.
fn bedrock_connect(session: &NetworkSession) -> Result<BedrockConnection, String> {
    let target = resolve(session)?;
    let socket = UdpSocket::bind("0.0.0.0:0").map_err(|e| e.to_string())?;
    socket.set_read_timeout(Some(Duration::from_secs(2))).ok();
    socket.set_write_timeout(Some(Duration::from_secs(2))).ok();
    let mut buffer = [0u8; 4096];
    let now = now_ms();
    let client_guid = 0x0102_0304_0506_0708u64;

    socket.send_to(&unconnected_ping(now, client_guid), target).map_err(|e| e.to_string())?;
    let (read, from) = socket.recv_from(&mut buffer).map_err(|e| e.to_string())?;
    let pong = parse_unconnected_pong(&buffer[..read]).map_err(|e| e.to_string())?;

    socket
        .send_to(&open_connection_request_1(1400, 11), target)
        .map_err(|e| e.to_string())?;
    let (read, _) = socket.recv_from(&mut buffer).map_err(|e| e.to_string())?;
    let reply1 = parse_open_connection_reply_1(&buffer[..read]).map_err(|e| e.to_string())?;
    if reply1.server_guid != pong.server_guid {
        return Err("RakNet GUID mismatch".to_owned());
    }

    let local = socket.local_addr().map_err(|e| e.to_string())?;
    socket
        .send_to(
            &open_connection_request_2(&local.ip(), session.port, reply1.mtu, client_guid),
            from,
        )
        .map_err(|e| e.to_string())?;
    let (read, _) = socket.recv_from(&mut buffer).map_err(|e| e.to_string())?;
    let reply2 = parse_open_connection_reply_2(&buffer[..read]).map_err(|e| e.to_string())?;
    if reply2.server_guid != pong.server_guid {
        return Err("RakNet reply 2 GUID mismatch".to_owned());
    }
    socket.send_to(&encode_ack(0), from).map_err(|e| e.to_string())?;

    let request = connection_request(now, client_guid, false);
    socket
        .send_to(&frame_set(0, &request, 3), from)
        .map_err(|e| e.to_string())?;
    let mut accepted_time = now;
    let mut accepted_sequence = 0;
    let mut connected = false;
    for _ in 0..8 {
        let (read, _) = socket.recv_from(&mut buffer).map_err(|e| e.to_string())?;
        let frames = parse_frame_set(&buffer[..read]).map_err(|e| e.to_string())?;
        for frame in &frames.frames {
            if frame.body.first() == Some(&0x10) {
                let (request_time, time) = parse_connection_request_accepted(&frame.body)
                    .map_err(|e| e.to_string())?;
                if request_time != now {
                    return Err("RakNet connection request timestamp mismatch".to_owned());
                }
                accepted_time = time;
                accepted_sequence = frames.sequence;
                connected = true;
            }
        }
        if connected {
            break;
        }
    }
    if !connected {
        return Err("RakNet connection request was not accepted".to_owned());
    }
    socket
        .send_to(&encode_ack(accepted_sequence), from)
        .map_err(|e| e.to_string())?;
    let incoming = new_incoming_connection(&local.ip(), local.port(), now, accepted_time);
    socket
        .send_to(&frame_set(1, &incoming, 3), from)
        .map_err(|e| e.to_string())?;

    let (chain, client) = bedrock_offline_login_fixtures(
        &session.username,
        &format!("{}:{}", session.host, session.port),
        now,
    );
    let login = bedrock_login_packet(113, &chain, &client);
    socket
        .send_to(&frame_set(2, &bedrock_batch_zlib(&[login]), 3), from)
        .map_err(|e| e.to_string())?;

    for _ in 0..8 {
        let (read, _) = socket.recv_from(&mut buffer).map_err(|e| e.to_string())?;
        if buffer[0] == 0xc0 || buffer[0] == 0xc8 {
            continue; // ACK/NACK for our reliable frames, not a game packet.
        }
        let frames = frame_bodies(&buffer[..read])?;
        for body in frames {
            if body.first() != Some(&0xfe) {
                continue;
            }
            let packets = parse_bedrock_batch(&body).map_err(|e| e.to_string())?;
            for packet in packets {
                if packet.first() != Some(&0x02) {
                    continue;
                }
                return match parse_bedrock_play_status(&packet).map_err(|e| e.to_string())? {
                    0 => Ok(BedrockConnection { socket, peer: from, server_id: pong.server_id }),
                    status => Err(format!("Bedrock login rejected with play status {status}")),
                };
            }
        }
    }
    Err("Bedrock login ended before Play Status".to_owned())
}

fn probe_bedrock(session: &NetworkSession) -> Result<String, String> {
    bedrock_connect(session).map(|connection| connection.server_id)
}

fn is_current(generation: u64) -> bool {
    SESSION
        .lock()
        .ok()
        .and_then(|guard| guard.as_ref().filter(|slot| slot.generation == generation).map(|_| ()))
        .is_some()
}

/// Java serverbound Chat (0x01 on 1.12.2). The message is deliberately not
/// echoed locally here: `chat::send` already printed it after the event gate.
fn java_chat_packet(text: &str) -> Vec<u8> {
    let mut body = vec![0x01];
    body.extend_from_slice(&encode_java_string(text));
    java_packet(&body)
}

/// Bedrock Text (0x09) inside a compressed batch. Type 0 means a normal chat
/// message; no command prefix handling is added here because the Lua command
/// bus already consumes `/` messages before they reach this function.
fn bedrock_text_packet(sender: &str, message: &str) -> Vec<u8> {
    let mut out = vec![0x09, 0x01]; // chat
    out.extend_from_slice(&encode_bedrock_string_bytes(sender));
    out.extend_from_slice(&encode_bedrock_string_bytes(message));
    out
}

/// Read one length-prefixed packet, treating a short read timeout as "no packet
/// yet" rather than an error so outbound chat can be pumped every 100 ms.
fn read_java_packet_timeout(stream: &mut TcpStream) -> Result<Option<Vec<u8>>, String> {
    let mut length = 0u32;
    for index in 0..5 {
        let mut byte = [0u8; 1];
        match stream.read_exact(&mut byte) {
            Ok(()) => {}
            Err(error) if matches!(error.kind(), std::io::ErrorKind::WouldBlock | std::io::ErrorKind::TimedOut) => {
                return Ok(None);
            }
            Err(error) => return Err(error.to_string()),
        }
        length |= ((byte[0] & 0x7f) as u32) << (7 * index);
        if byte[0] & 0x80 == 0 {
            break;
        }
        if index == 4 {
            return Err("invalid VarInt length".to_owned());
        }
    }
    let mut body = vec![0u8; length as usize];
    match stream.read_exact(&mut body) {
        Ok(()) => Ok(Some(body)),
        Err(error) if matches!(error.kind(), std::io::ErrorKind::WouldBlock | std::io::ErrorKind::TimedOut) => {
            Ok(None)
        }
        Err(error) => Err(error.to_string()),
    }
}

/// Keep the Java TCP socket alive after Login Success, translating inbound
/// chat/player-list/disconnect packets into queued Lua events and writing chat
/// lines from `g.chat.send` back to the server.
fn java_play_session(
    session: &NetworkSession,
    generation: u64,
    receiver: Receiver<OutboundMessage>,
) -> Result<(), String> {
    let started = Instant::now();
    let (mut stream, login, join) = java_login_stream(session)?;
    stream.set_read_timeout(Some(Duration::from_millis(100))).ok();
    stream.set_write_timeout(Some(Duration::from_millis(100))).ok();
    let online = SessionInfo {
        host: session.host.clone(),
        port: session.port,
        phase: SessionPhase::Online,
        server_id: login.username.clone(),
        latency_ms: started.elapsed().as_millis() as u64,
        error: String::new(),
    };
    publish(generation, PlayEvent::status(&online));
    DIMENSION.store(join.dimension, Ordering::SeqCst);
    set_entity_id(generation, join.entity_id as i64);

    loop {
        if !is_current(generation) {
            return Ok(());
        }
        loop {
            match receiver.try_recv() {
                Ok(OutboundMessage::Chat(text)) => {
                    stream.write_all(&java_chat_packet(&text)).map_err(|e| e.to_string())?;
                }
                Ok(OutboundMessage::KeepAlive(id)) => {
                    stream.write_all(&java_packet(&jp::keep_alive_reply(id))).map_err(|e| e.to_string())?;
                }
                Ok(OutboundMessage::TeleportConfirm(id)) => {
                    stream
                        .write_all(&java_packet(&jp::teleport_confirm(id)))
                        .map_err(|e| e.to_string())?;
                }
                Ok(OutboundMessage::PlayerPosition { x, eye_y, z, yaw, pitch, on_ground }) => {
                    let packet = jp::player_position_packet(x, eye_y, z, yaw, pitch, on_ground);
                    stream.write_all(&java_packet(&packet)).map_err(|e| e.to_string())?;
                }
                Err(mpsc::TryRecvError::Empty) => break,
                Err(mpsc::TryRecvError::Disconnected) => return Ok(()),
            }
        }
        let Some(body) = read_java_packet_timeout(&mut stream)? else { continue };
        match body.first().copied() {
            Some(0x0f) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let message = parse_java_chat(&body, session.protocol)?;
                publish(generation, PlayEvent::Chat { sender: String::new(), message });
            }
            Some(0x02) if session.protocol != JAVA_PROTOCOL_1_12_2 => {
                let message = parse_java_chat(&body, session.protocol)?;
                publish(generation, PlayEvent::Chat { sender: String::new(), message });
            }
            Some(0x1a) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let reason = jp::parse_play_disconnect(&body).unwrap_or_else(|_| "Java disconnect".to_owned());
                publish(generation, PlayEvent::Disconnect { reason: reason.clone() });
                return Err(reason);
            }
            Some(0x2e) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let delta = jp::parse_player_list(&body, session.protocol)?;
                for name in delta.joined {
                    add_player(generation, &name, 0);
                }
                for name in delta.left {
                    remove_player(generation, &name);
                }
            }
            Some(0x20) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let decoded = jp::parse_chunk_data(&body, DIMENSION.load(Ordering::SeqCst))?;
                store_remote_chunk(generation, decoded.chunk, decoded.block_entities);
            }
            Some(0x1d) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (x, z) = jp::parse_unload_chunk(&body)?;
                unload_remote_chunk(generation, x, z);
            }
            Some(0x1c) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let explosion = jp::parse_explosion(&body)?;
                publish(
                    generation,
                    PlayEvent::Explosion {
                        x: explosion.x,
                        y: explosion.y,
                        z: explosion.z,
                        strength: explosion.strength,
                        records: explosion.records.len(),
                        motion: [explosion.motion.0, explosion.motion.1, explosion.motion.2],
                    },
                );
            }
            Some(0x0c) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let bar = jp::parse_boss_bar(&body)?;
                publish(
                    generation,
                    PlayEvent::BossBar {
                        uuid: bar.uuid,
                        action: bar.action,
                        title: bar.title,
                        health: bar.health,
                        color: bar.color,
                        division: bar.division,
                        flags: bar.flags,
                    },
                );
            }
            Some(0x22) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let particle = jp::parse_particle(&body)?;
                publish(
                    generation,
                    PlayEvent::Particle {
                        particle_id: particle.particle_id,
                        long_distance: particle.long_distance,
                        x: particle.x,
                        y: particle.y,
                        z: particle.z,
                        count: particle.count,
                    },
                );
            }
            Some(0x4e) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let properties = jp::parse_entity_properties(&body)?;
                let modifier_count = properties.properties.iter().map(|p| p.modifiers.len()).sum();
                publish(
                    generation,
                    PlayEvent::EntityProperties {
                        entity_id: properties.entity_id,
                        properties: properties.properties.len(),
                        modifiers: modifier_count,
                    },
                );
            }
            Some(0x29) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let vehicle = jp::parse_vehicle_move(&body)?;
                publish(
                    generation,
                    PlayEvent::VehicleMove {
                        x: vehicle.x,
                        y: vehicle.y,
                        z: vehicle.z,
                        yaw: vehicle.yaw,
                        pitch: vehicle.pitch,
                    },
                );
            }
            Some(0x0b) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                apply_block_change(generation, jp::parse_block_change(&body)?);
            }
            Some(0x10) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                apply_multi_block_change(generation, jp::parse_multi_block_change(&body)?);
            }
            Some(0x09) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (x, y, z, _action, nbt) = jp::parse_update_block_entity(&body)?;
                let id = nbt.get("id").and_then(crate::save::Nbt::as_str).unwrap_or("unknown").to_owned();
                crate::save::set_block_entity(x, y, z, nbt);
                publish(generation, PlayEvent::BlockEntity { x, y, z, id });
            }
            Some(0x1f) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let id = jp::parse_keep_alive(&body)?;
                if let Ok(outbound) = OUTBOUND.lock() {
                    if let Some(sender) = outbound.as_ref() {
                        let _ = sender.send(OutboundMessage::KeepAlive(id));
                    }
                }
            }
            Some(0x2f) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let position = jp::parse_player_position(&body, local_position())?;
                if let Ok(outbound) = OUTBOUND.lock() {
                    if let Some(sender) = outbound.as_ref() {
                        let _ = sender.send(OutboundMessage::TeleportConfirm(position.teleport_id));
                    }
                }
                set_local_position(generation, position);
            }
            Some(0x46) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (x, y, z) = jp::parse_spawn_position(&body)?;
                crate::events::emit(
                    "world_spawn",
                    &[
                        ("x", crate::events::Field::Number(x as f64)),
                        ("y", crate::events::Field::Number(y as f64)),
                        ("z", crate::events::Field::Number(z as f64)),
                    ],
                );
            }
            Some(0x0d) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let difficulty = jp::parse_server_difficulty(&body)?;
                crate::events::emit(
                    "server_difficulty",
                    &[("difficulty", crate::events::Field::Number(difficulty as f64))],
                );
            }
            Some(0x2c) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (flags, fly_speed, fov) = jp::parse_player_abilities(&body)?;
                crate::events::emit(
                    "player_abilities",
                    &[
                        ("flags", crate::events::Field::Number(flags as f64)),
                        ("fly_speed", crate::events::Field::Number(fly_speed as f64)),
                        ("fov", crate::events::Field::Number(fov as f64)),
                    ],
                );
            }
            Some(0x47) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (world_age, time_of_day) = jp::parse_time_update(&body)?;
                publish(generation, PlayEvent::TimeUpdate { world_age, time_of_day });
            }
            Some(0x41) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (health, food, saturation) = jp::parse_update_health(&body)?;
                publish(generation, PlayEvent::HealthUpdate { health, food, saturation });
            }
            Some(0x35) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (dimension, difficulty, gamemode, level_type) = jp::parse_respawn(&body)?;
                if is_current(generation) {
                    DIMENSION.store(dimension, Ordering::SeqCst);
                }
                publish(generation, PlayEvent::Respawn { dimension, difficulty, gamemode, level_type });
            }
            Some(0x3a) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let slot = jp::parse_held_item_change(&body)?;
                publish(generation, PlayEvent::HeldItemChange { slot });
            }
            Some(0x40) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (experience_bar, level, total_experience) = jp::parse_set_experience(&body)?;
                publish(
                    generation,
                    PlayEvent::ExperienceUpdate { experience_bar, level, total_experience },
                );
            }
            Some(0x1b) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (entity_id, status) = jp::parse_entity_status(&body)?;
                publish(generation, PlayEvent::EntityStatus { entity_id, status });
            }
            Some(0x1e) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (reason, value) = jp::parse_change_game_state(&body)?;
                publish(generation, PlayEvent::GameState { reason, value });
            }
            Some(0x36) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (entity_id, head_yaw) = jp::parse_entity_head_rotation(&body)?;
                publish(generation, PlayEvent::EntityHeadRotation { entity_id, head_yaw });
            }
            Some(0x3d) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (entity_id, vehicle_id, leash) = jp::parse_attach_entity(&body)?;
                publish(generation, PlayEvent::EntityAttach { entity_id, vehicle_id, leash });
            }
            Some(0x43) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (vehicle_id, passengers) = jp::parse_set_passengers(&body)?;
                publish(generation, PlayEvent::EntityPassengers { vehicle_id, passengers });
            }
            Some(0x06) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (entity_id, animation) = jp::parse_animation(&body)?;
                publish(generation, PlayEvent::EntityAnimation { entity_id, animation });
            }
            Some(0x3e) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (entity_id, vx, vy, vz) = jp::parse_entity_velocity(&body)?;
                publish(generation, PlayEvent::EntityVelocity { entity_id, velocity: [vx, vy, vz] });
            }
            Some(0x4b) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (collected_entity_id, collector_entity_id, count) = jp::parse_collect_item(&body)?;
                publish(generation, PlayEvent::CollectItem { collected_entity_id, collector_entity_id, count });
            }
            Some(0x3f) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (entity_id, slot, item) = jp::parse_entity_equipment(&body)?;
                publish(generation, PlayEvent::EntityEquipment { entity_id, slot, item });
            }
            Some(0x4f) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (entity_id, effect_id, amplifier, duration, show_particles) = jp::parse_entity_effect(&body)?;
                publish(generation, PlayEvent::EntityEffect { entity_id, effect_id, amplifier, duration, show_particles });
            }
            Some(0x33) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (entity_id, effect_id) = jp::parse_remove_entity_effect(&body)?;
                publish(generation, PlayEvent::RemoveEntityEffect { entity_id, effect_id });
            }
            Some(0x19) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (name, category, x, y, z, volume, pitch) = jp::parse_named_sound_effect(&body)?;
                publish(generation, PlayEvent::NamedSound { name, category, x, y, z, volume, pitch });
            }
            Some(0x49) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (sound_id, category, x, y, z, volume, pitch) = jp::parse_sound_effect(&body)?;
                publish(generation, PlayEvent::SoundEffect { sound_id, category, x, y, z, volume, pitch });
            }
            Some(0x30) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (entity_id, x, y, z) = jp::parse_use_bed(&body)?;
                publish(generation, PlayEvent::UseBed { entity_id, x, y, z });
            }
            Some(0x39) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let camera_id = jp::parse_camera(&body)?;
                publish(generation, PlayEvent::Camera { camera_id });
            }
            Some(0x17) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (item_id, ticks) = jp::parse_set_cooldown(&body)?;
                publish(generation, PlayEvent::SetCooldown { item_id, ticks });
            }
            Some(0x4a) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (header, footer) = jp::parse_playerlist_header(&body)?;
                publish(generation, PlayEvent::PlayerListHeader { header, footer });
            }
            Some(0x2d) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (event, duration, player_id, entity_id, message) = jp::parse_combat_event(&body)?;
                publish(generation, PlayEvent::CombatEvent { event, duration, player_id, entity_id, message });
            }
            Some(0x48) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (action, text, fade_in, stay, fade_out) = jp::parse_title(&body)?;
                publish(generation, PlayEvent::Title { action, text, fade_in, stay, fade_out });
            }
            Some(0x38) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (action, x, z, old_radius, new_radius, speed, portal_teleport_boundary, warning_time, warning_blocks) = jp::parse_world_border(&body)?;
                publish(generation, PlayEvent::WorldBorder { action, x, z, old_radius, new_radius, speed, portal_teleport_boundary, warning_time, warning_blocks });
            }
            Some(0x13) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (window_id, inventory_type, title, slot_count) = jp::parse_open_window(&body)?;
                publish(generation, PlayEvent::OpenWindow { window_id, inventory_type, title, slot_count });
            }
            Some(0x12) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let window_id = jp::parse_close_window(&body)?;
                publish(generation, PlayEvent::CloseWindow { window_id });
            }
            Some(0x16) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (window_id, slot, item) = jp::parse_set_slot(&body)?;
                publish(generation, PlayEvent::SetSlot { window_id, slot, item });
            }
            Some(0x14) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (window_id, count) = jp::parse_window_items(&body)?;
                publish(generation, PlayEvent::WindowItems { window_id, count });
            }
            Some(0x15) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (window_id, property, value) = jp::parse_window_property(&body)?;
                publish(generation, PlayEvent::WindowProperty { window_id, property, value });
            }
            Some(0x11) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (window_id, action, accepted) = jp::parse_confirm_transaction(&body)?;
                publish(generation, PlayEvent::ConfirmTransaction { window_id, action, accepted });
            }
            Some(0x0a) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (x, y, z, byte1, byte2, block_id) = jp::parse_block_action(&body)?;
                publish(generation, PlayEvent::BlockAction { x, y, z, byte1, byte2, block_id });
            }
            Some(0x08) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (entity_id, x, y, z, stage) = jp::parse_block_break_animation(&body)?;
                publish(generation, PlayEvent::BlockBreakAnimation { entity_id, x, y, z, stage });
            }
            Some(0x21) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                let (effect_id, x, y, z, data, global) = jp::parse_world_event(&body)?;
                publish(generation, PlayEvent::WorldEvent { effect_id, x, y, z, data, global });
            }
            Some(0x00) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                spawn_remote_entity(generation, jp::parse_spawn_object(&body)?);
            }
            Some(0x01) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                spawn_remote_entity(generation, jp::parse_spawn_experience_orb(&body)?);
            }
            Some(0x02) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                spawn_remote_entity(generation, jp::parse_spawn_global_entity(&body)?);
            }
            Some(0x03) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                spawn_remote_entity(generation, jp::parse_spawn_mob(&body)?);
            }
            Some(0x04) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                spawn_remote_entity(generation, jp::parse_spawn_painting(&body)?);
            }
            Some(0x05) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                spawn_remote_entity(generation, jp::parse_spawn_player(&body)?);
            }
            Some(0x26) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                move_remote_entity(generation, jp::parse_entity_relative_move(&body)?);
            }
            Some(0x27) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                move_remote_entity(generation, jp::parse_entity_look_relative_move(&body)?);
            }
            Some(0x28) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                move_remote_entity(generation, jp::parse_entity_look(&body)?);
            }
            Some(0x4c) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                teleport_remote_entity(generation, jp::parse_entity_teleport(&body)?);
            }
            Some(0x32) if session.protocol == JAVA_PROTOCOL_1_12_2 => {
                destroy_remote_entities(generation, jp::parse_destroy_entities(&body)?);
            }
            _ => {}
        }
    }
}

/// Keep the RakNet socket alive after Play Status. ACKs are sent for received
/// datagrams; chat is batched with the same zlib layout used during login.
fn bedrock_play_session(
    session: &NetworkSession,
    generation: u64,
    receiver: Receiver<OutboundMessage>,
) -> Result<(), String> {
    let started = Instant::now();
    let connection = bedrock_connect(session)?;
    connection.socket.set_read_timeout(Some(Duration::from_millis(100))).ok();
    let online = SessionInfo {
        host: session.host.clone(),
        port: session.port,
        phase: SessionPhase::Online,
        server_id: connection.server_id.clone(),
        latency_ms: started.elapsed().as_millis() as u64,
        error: String::new(),
    };
    publish(generation, PlayEvent::status(&online));
    let mut sequence = 3u32;
    let mut buffer = [0u8; 8192];

    loop {
        if !is_current(generation) {
            return Ok(());
        }
        loop {
            match receiver.try_recv() {
                Ok(OutboundMessage::Chat(text)) => {
                    let packet = bedrock_text_packet(&session.username, &text);
                    let batch = bedrock_batch_zlib(&[packet]);
                    connection
                        .socket
                        .send_to(&frame_set(sequence, &batch, 3), connection.peer)
                        .map_err(|e| e.to_string())?;
                    sequence += 1;
                }
                // Java-only control messages are ignored by the offline
                // Bedrock transport rather than being faked as game packets.
                Ok(OutboundMessage::KeepAlive(_))
                | Ok(OutboundMessage::TeleportConfirm(_))
                | Ok(OutboundMessage::PlayerPosition { .. }) => {}
                Err(mpsc::TryRecvError::Empty) => break,
                Err(mpsc::TryRecvError::Disconnected) => return Ok(()),
            }
        }
        let (read, _) = match connection.socket.recv_from(&mut buffer) {
            Ok(value) => value,
            Err(error) if matches!(error.kind(), std::io::ErrorKind::WouldBlock | std::io::ErrorKind::TimedOut) => continue,
            Err(error) => return Err(error.to_string()),
        };
        if matches!(buffer.first(), Some(0xc0 | 0xc8)) {
            continue;
        }
        let frames = match parse_frame_set(&buffer[..read]) {
            Ok(frames) => frames,
            Err(_) => continue,
        };
        connection
            .socket
            .send_to(&encode_ack(frames.sequence), connection.peer)
            .map_err(|e| e.to_string())?;
        for frame in &frames.frames {
            let packets = match parse_bedrock_batch(&frame.body) {
                Ok(packets) => packets,
                Err(_) => continue,
            };
            for packet in &packets {
                match packet.first().copied() {
                    Some(0x02) => {
                        if parse_bedrock_play_status(packet).map_err(|e| e.to_string())? != 0 {
                            return Err("Bedrock server rejected the live session".to_owned());
                        }
                    }
                    Some(0x0b) => {
                        let entity_id = parse_bedrock_start_game(packet)?;
                        set_entity_id(generation, entity_id);
                    }
                    Some(0x09) => {
                        let (sender, message) = parse_bedrock_text(packet)?;
                        publish(generation, PlayEvent::Chat { sender, message });
                    }
                    Some(0x0a) => {
                        let (_started, time_of_day) = parse_bedrock_set_time(packet)?;
                        publish(
                            generation,
                            PlayEvent::TimeUpdate {
                                world_age: time_of_day,
                                time_of_day,
                            },
                        );
                    }
                    Some(0x0c) => {
                        if let Some(spawned) = parse_bedrock_add_player(packet)? {
                            spawn_remote_entity(generation, spawned);
                        }
                    }
                    Some(0x0d) => {
                        if let Some(spawned) = parse_bedrock_add_entity(packet)? {
                            spawn_remote_entity(generation, spawned);
                        }
                    }
                    Some(0x0e) => {
                        let id = parse_bedrock_remove_entity(packet)?;
                        destroy_remote_entities(generation, vec![id]);
                    }
                    Some(0x12) => {
                        if let Some(movement) = parse_bedrock_move_entity(packet)? {
                            teleport_remote_entity(generation, movement);
                        }
                    }
                    Some(0x13) => {
                        if let Some(update) = parse_bedrock_move_player(packet)? {
                            if Some(update.id) == entity_id() {
                                set_local_position(
                                    generation,
                                    jp::PlayerPosition {
                                        x: update.x,
                                        y: update.y,
                                        z: update.z,
                                        yaw: update.yaw,
                                        pitch: update.pitch,
                                        flags: 0,
                                        teleport_id: 0,
                                    },
                                );
                            } else {
                                teleport_remote_entity(
                                    generation,
                                    jp::EntityTeleport {
                                        id: update.id,
                                        x: update.x,
                                        y: update.y,
                                        z: update.z,
                                        yaw: update.yaw,
                                        pitch: update.pitch,
                                    },
                                );
                            }
                        }
                    }
                    Some(0x16) => {
                        if let Some(change) = parse_bedrock_update_block(packet)? {
                            apply_block_change(generation, change);
                        }
                    }
                    Some(0x3a) => {
                        if let Some(decoded) = parse_bedrock_full_chunk(packet)? {
                            store_remote_chunk(generation, decoded.chunk, decoded.block_entities);
                        }
                    }
                    Some(0x3f) => {
                        let delta = parse_bedrock_player_list(packet)?;
                        for player in delta.joined {
                            add_player(generation, &player.name, player.entity_id);
                        }
                        for name in delta.left {
                            remove_player(generation, &name);
                        }
                    }
                    _ => {}
                }
            }
        }
    }
}

#[allow(dead_code)] // retained for the server-list status query path
fn java_status_probe(session: &NetworkSession) -> Result<String, String> {
    let target = resolve(session)?;
    supported_java_protocol(session.protocol).map_err(|e| e.to_string())?;
    let mut stream = TcpStream::connect_timeout(&target, Duration::from_secs(2))
        .map_err(|e| e.to_string())?;
    stream.set_read_timeout(Some(Duration::from_secs(2))).ok();
    stream.set_write_timeout(Some(Duration::from_secs(2))).ok();
    stream
        .write_all(&java_handshake(&session.host, session.port, session.protocol, 1))
        .map_err(|e| e.to_string())?;
    let mut ping = vec![0x01];
    ping.extend_from_slice(&now_ms().to_be_bytes());
    stream.write_all(&java_packet(&ping)).map_err(|e| e.to_string())?;
    let body = read_java_packet(&mut stream).map_err(|e| e.to_string())?;
    parse_java_status(&body)
}

/// Result of a Java login that reached `Join Game` without encryption.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct JavaLogin {
    pub username: String,
    pub uuid: String,
}

/// Minimal fields decoded from Java `Join Game`: enough to give Lua mods a real
/// local entity id and dimension without modelling every play packet.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct JavaJoin {
    pub entity_id: i32,
    pub gamemode: u8,
    pub dimension: i32,
    pub level_type: String,
}

struct Cursor<'a> {
    data: &'a [u8],
    offset: usize,
}

impl<'a> Cursor<'a> {
    fn new(data: &'a [u8]) -> Self {
        Self { data, offset: 0 }
    }

    fn take(&mut self, count: usize) -> Result<&'a [u8], String> {
        if self.data.len() < self.offset + count {
            return Err("packet body is shorter than expected".to_owned());
        }
        let slice = &self.data[self.offset..self.offset + count];
        self.offset += count;
        Ok(slice)
    }

    fn u8(&mut self) -> Result<u8, String> {
        Ok(self.take(1)?[0])
    }

    fn i8(&mut self) -> Result<i8, String> {
        Ok(self.u8()? as i8)
    }

    fn i32(&mut self) -> Result<i32, String> {
        Ok(i32::from_be_bytes(self.take(4)?.try_into().expect("4 bytes")))
    }

    fn varint(&mut self) -> Result<i32, String> {
        let start = self.offset;
        while self.offset < self.data.len() && self.data[self.offset] & 0x80 != 0 {
            self.offset += 1;
        }
        if self.offset >= self.data.len() {
            return Err("unterminated VarInt".to_owned());
        }
        self.offset += 1;
        let (value, used) = decode_varint(&self.data[start..]).map_err(|e| e.to_string())?;
        self.offset = start + used;
        Ok(value)
    }

    fn string(&mut self) -> Result<String, String> {
        let length = self.varint()?.max(0) as usize;
        let bytes = self.take(length)?;
        std::str::from_utf8(bytes).map(str::to_owned).map_err(|e| e.to_string())
    }
}

/// Bedrock protocol 113 cursor. Bedrock uses unsigned VarInts for lengths,
/// zigzag signed VarInts for entity/runtime ids, and little-endian scalars.
struct BedrockCursor<'a> {
    data: &'a [u8],
    offset: usize,
}

impl<'a> BedrockCursor<'a> {
    fn new(data: &'a [u8]) -> Self {
        Self { data, offset: 0 }
    }

    fn take(&mut self, count: usize) -> Result<&'a [u8], String> {
        if self.data.len() < self.offset + count {
            return Err("bedrock packet body is shorter than expected".to_owned());
        }
        let slice = &self.data[self.offset..self.offset + count];
        self.offset += count;
        Ok(slice)
    }

    fn remaining(&self) -> usize {
        self.data.len().saturating_sub(self.offset)
    }

    fn u8(&mut self) -> Result<u8, String> {
        Ok(self.take(1)?[0])
    }

    fn bool(&mut self) -> Result<bool, String> {
        Ok(self.u8()? != 0)
    }

    fn i16_le(&mut self) -> Result<i16, String> {
        Ok(i16::from_le_bytes(self.take(2)?.try_into().expect("2 bytes")))
    }

    fn u16_le(&mut self) -> Result<u16, String> {
        Ok(u16::from_le_bytes(self.take(2)?.try_into().expect("2 bytes")))
    }

    fn i32_le(&mut self) -> Result<i32, String> {
        Ok(i32::from_le_bytes(self.take(4)?.try_into().expect("4 bytes")))
    }

    fn u32_le(&mut self) -> Result<u32, String> {
        Ok(u32::from_le_bytes(self.take(4)?.try_into().expect("4 bytes")))
    }

    fn i64_le(&mut self) -> Result<i64, String> {
        Ok(i64::from_le_bytes(self.take(8)?.try_into().expect("8 bytes")))
    }

    fn f32_le(&mut self) -> Result<f32, String> {
        Ok(f32::from_le_bytes(self.take(4)?.try_into().expect("4 bytes")))
    }

    fn f64_le(&mut self) -> Result<f64, String> {
        Ok(f64::from_le_bytes(self.take(8)?.try_into().expect("8 bytes")))
    }

    fn unsigned_var_u64(&mut self) -> Result<u64, String> {
        let mut value = 0u64;
        for shift in (0..64).step_by(7) {
            let byte = self.u8()?;
            value |= ((byte & 0x7f) as u64) << shift;
            if byte & 0x80 == 0 {
                return Ok(value);
            }
        }
        Err("unterminated bedrock unsigned VarInt".to_owned())
    }

    fn unsigned_var_u32(&mut self) -> Result<u32, String> {
        let value = self.unsigned_var_u64()?;
        u32::try_from(value).map_err(|_| "bedrock unsigned VarInt overflow".to_owned())
    }

    fn signed_var_i64(&mut self) -> Result<i64, String> {
        let raw = self.unsigned_var_u64()?;
        Ok(((raw >> 1) as i64) ^ -((raw & 1) as i64))
    }

    fn signed_var_i32(&mut self) -> Result<i32, String> {
        let value = self.signed_var_i64()?;
        i32::try_from(value).map_err(|_| "bedrock signed VarInt overflow".to_owned())
    }

    fn string(&mut self) -> Result<String, String> {
        let length = self.unsigned_var_u32()? as usize;
        let bytes = self.take(length)?;
        std::str::from_utf8(bytes).map(str::to_owned).map_err(|e| e.to_string())
    }

    fn bytes(&mut self) -> Result<Vec<u8>, String> {
        let length = self.unsigned_var_u32()? as usize;
        Ok(self.take(length)?.to_vec())
    }

    fn uuid(&mut self) -> Result<String, String> {
        let bytes = self.take(16)?;
        Ok(format!(
            "{:02x}{:02x}{:02x}{:02x}-{:02x}{:02x}-{:02x}{:02x}-{:02x}{:02x}-{:02x}{:02x}{:02x}{:02x}{:02x}{:02x}",
            bytes[0], bytes[1], bytes[2], bytes[3], bytes[4], bytes[5], bytes[6], bytes[7],
            bytes[8], bytes[9], bytes[10], bytes[11], bytes[12], bytes[13], bytes[14], bytes[15]
        ))
    }

    fn block_pos(&mut self) -> Result<(i32, i32, i32), String> {
        let x = self.signed_var_i32()?;
        let y = self.unsigned_var_u32()? as i32;
        let z = self.signed_var_i32()?;
        Ok((x, y, z))
    }

    fn entity_runtime_id(&mut self) -> Result<i64, String> {
        self.signed_var_i64()
    }
}

/// Extract a Chat JSON `text` field without depending on a full chat parser.
fn json_text_field(value: &str) -> Option<String> {
    let parsed = crate::json::parse(value).ok()?;
    if let Some(text) = parsed.as_str() {
        return Some(text.to_owned());
    }
    parsed.get("text").and_then(crate::json::Json::as_str).map(str::to_owned)
}

/// Parse Java `Login Success` (0x02 on protocol 340).
pub fn parse_java_login_success(body: &[u8]) -> Result<JavaLogin, String> {
    if body.first() != Some(&0x02) {
        return Err("unexpected login success packet".to_owned());
    }
    let text = std::str::from_utf8(&body[1..]).map_err(|e| e.to_string())?;
    let value = crate::json::parse(text)?;
    let uuid = value
        .get("uuid")
        .and_then(crate::json::Json::as_str)
        .ok_or("missing login uuid")?
        .to_owned();
    let username = value
        .get("name")
        .and_then(crate::json::Json::as_str)
        .ok_or("missing login username")?
        .to_owned();
    Ok(JavaLogin { username, uuid })
}

/// Parse Java `Disconnect` during login (0x00) or play (0x1A on 1.12.2).
pub fn parse_java_disconnect(body: &[u8]) -> Result<String, String> {
    let text = std::str::from_utf8(&body[1..]).map_err(|e| e.to_string())?;
    Ok(json_text_field(text).unwrap_or_else(|| text.to_owned()))
}

/// Parse Java `Chat Message` (0x0F on 1.12.2). The trailing position byte is
/// ignored; mods receive only the rendered text via `chat_receive`.
pub fn parse_java_chat(body: &[u8], protocol: i32) -> Result<String, String> {
    let expected = if protocol == JAVA_PROTOCOL_1_12_2 { 0x0f } else { 0x02 };
    if body.first() != Some(&expected) {
        return Err("unexpected chat packet".to_owned());
    }
    let mut cursor = Cursor::new(&body[1..]);
    let text = cursor.string()?;
    Ok(json_text_field(&text).unwrap_or(text))
}

/// Parse Java `Join Game`, keeping the local entity id, mode and dimension.
pub fn parse_java_join_game(body: &[u8], protocol: i32) -> Result<JavaJoin, String> {
    let expected = if protocol == JAVA_PROTOCOL_1_12_2 { 0x23 } else { 0x01 };
    if body.first() != Some(&expected) {
        return Err("unexpected join game packet".to_owned());
    }
    let mut cursor = Cursor::new(&body[1..]);
    let entity_id = cursor.i32()?;
    let gamemode = cursor.u8()?;
    let dimension = if protocol == JAVA_PROTOCOL_1_12_2 { cursor.i32()? } else { cursor.i8()? as i32 };
    let _difficulty = cursor.u8()?;
    if protocol == JAVA_PROTOCOL_1_12_2 {
        let _max_players = cursor.u8()?;
    }
    let level_type = cursor.string()?;
    Ok(JavaJoin { entity_id, gamemode, dimension, level_type })
}

/// Add/remove actions decoded from Java `Player List Item` (0x2E on 1.12.2).
/// Kept as a thin alias so older callers and tests do not depend on internal
/// protocol-module paths.
pub type PlayerListDelta = jp::PlayerListDelta;

/// Parse the add/remove actions of Java `Player List Item` (0x2E on 1.12.2).
pub fn parse_java_player_list(body: &[u8], protocol: i32) -> Result<PlayerListDelta, String> {
    jp::parse_player_list(body, protocol)
}

/// Bedrock Start Game (0x0b, protocol 113 / Minecraft 1.1.5). The second
/// signed VarInt is the runtime entity id used by movement/spawn packets.
pub fn parse_bedrock_start_game(body: &[u8]) -> Result<i64, String> {
    if body.first() != Some(&0x0b) {
        return Err("unexpected start game packet".to_owned());
    }
    let mut cursor = BedrockCursor::new(&body[1..]);
    let _unique_entity_id = cursor.signed_var_i64()?;
    let runtime_entity_id = cursor.signed_var_i64()?;
    Ok(runtime_entity_id)
}

/// Legacy protocol fixture kept only for old tests/tools that still label the
/// pre-113 StartGame id as 0x03. New code must use `parse_bedrock_start_game`.
pub fn parse_bedrock_legacy_start_game(body: &[u8]) -> Result<i64, String> {
    if body.first() != Some(&0x03) {
        return Err("unexpected legacy start game packet".to_owned());
    }
    let mut cursor = BedrockCursor::new(&body[1..]);
    Ok(cursor.signed_var_i64()?)
}

/// Bedrock Text (0x09) inside a batch. Type 0 is raw, 1 chat, 2 translation,
/// 3 popup, 4 tip, 5 system, 6 whisper. Chat-like types carry source+message.
pub fn parse_bedrock_text(body: &[u8]) -> Result<(String, String), String> {
    if body.first() != Some(&0x09) {
        return Err("unexpected text packet".to_owned());
    }
    let mut cursor = BedrockCursor::new(&body[1..]);
    let kind = cursor.u8()?;
    let mut source = String::new();
    let mut message;
    match kind {
        0 | 5 => {
            message = cursor.string()?;
        }
        2 => {
            message = cursor.string()?;
            let count = cursor.unsigned_var_u32()? as usize;
            let mut params = Vec::with_capacity(count.min(16));
            for _ in 0..count {
                params.push(cursor.string()?);
            }
            if !params.is_empty() {
                message = if message.is_empty() {
                    params.join(" ")
                } else {
                    format!("{message} {}", params.join(" "))
                };
            }
        }
        _ => {
            source = cursor.string()?;
            message = cursor.string()?;
        }
    }
    Ok((source, message))
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct BedrockPlayerListEntry {
    pub name: String,
    pub entity_id: i64,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct BedrockPlayerListDelta {
    pub joined: Vec<BedrockPlayerListEntry>,
    pub left: Vec<String>,
}

/// Bedrock SetTime (0x0a). Returns `(started, time_of_day)`.
pub fn parse_bedrock_set_time(body: &[u8]) -> Result<(bool, i64), String> {
    if body.first() != Some(&0x0a) {
        return Err("unexpected set time packet".to_owned());
    }
    let mut cursor = BedrockCursor::new(&body[1..]);
    let time = cursor.signed_var_i32()? as i64;
    let started = if cursor.remaining() > 0 { cursor.bool()? } else { true };
    Ok((started, time))
}

/// Bedrock RemoveEntity (0x0e).
pub fn parse_bedrock_remove_entity(body: &[u8]) -> Result<i64, String> {
    if body.first() != Some(&0x0e) {
        return Err("unexpected remove entity packet".to_owned());
    }
    let mut cursor = BedrockCursor::new(&body[1..]);
    cursor.entity_runtime_id()
}

/// Bedrock UpdateBlock (0x16). Returns a Java-style block change when flags
/// indicate a network block update. 1.1.x GenisysPro layout: blockId as
/// unsigned VarInt, then (flags<<4)|data as unsigned VarInt.
pub fn parse_bedrock_update_block(body: &[u8]) -> Result<Option<jp::BlockChange>, String> {
    if body.first() != Some(&0x16) {
        return Err("unexpected update block packet".to_owned());
    }
    let mut cursor = BedrockCursor::new(&body[1..]);
    let (x, y, z) = cursor.block_pos()?;
    let block_id = cursor.unsigned_var_u32()? as u16;
    let flags_and_data = cursor.unsigned_var_u32()?;
    let flags = flags_and_data >> 4;
    let data = (flags_and_data & 0x0f) as u16;
    if flags & 0x02 == 0 {
        return Ok(None);
    }
    Ok(Some(jp::BlockChange {
        x,
        y,
        z,
        state: crate::save::state_from_parts(block_id, data),
    }))
}

#[derive(Debug, Clone, PartialEq)]
pub struct BedrockMovePlayer {
    pub id: i64,
    pub x: f64,
    pub y: f64,
    pub z: f64,
    pub yaw: f32,
    pub pitch: f32,
}

/// Bedrock MovePlayer (0x13, protocol 113).
pub fn parse_bedrock_move_player(body: &[u8]) -> Result<Option<BedrockMovePlayer>, String> {
    if body.first() != Some(&0x13) {
        return Err("unexpected move player packet".to_owned());
    }
    let mut cursor = BedrockCursor::new(&body[1..]);
    let id = cursor.entity_runtime_id()?;
    let x = cursor.f32_le()? as f64;
    let y = cursor.f32_le()? as f64;
    let z = cursor.f32_le()? as f64;
    let pitch = cursor.f32_le()?;
    let yaw = cursor.f32_le()?;
    let _head_yaw = cursor.f32_le()?;
    let mode = cursor.u8()?;
    let _on_ground = cursor.bool()?;
    let _riding_eid = cursor.entity_runtime_id()?;
    if mode == 2 || mode == 3 {
        // teleport/respawn modes have extra fields we don't need for now.
    }
    Ok(Some(BedrockMovePlayer { id, x, y, z, yaw, pitch }))
}

/// Bedrock MoveEntity (0x12, protocol 113).
pub fn parse_bedrock_move_entity(body: &[u8]) -> Result<Option<jp::EntityTeleport>, String> {
    if body.first() != Some(&0x12) {
        return Err("unexpected move entity packet".to_owned());
    }
    let mut cursor = BedrockCursor::new(&body[1..]);
    let id = cursor.entity_runtime_id()?;
    let x = cursor.f32_le()? as f64;
    let y = cursor.f32_le()? as f64;
    let z = cursor.f32_le()? as f64;
    let pitch = cursor.u8()? as f32 * (360.0 / 256.0);
    let yaw = cursor.u8()? as f32 * (360.0 / 256.0);
    let head_yaw = cursor.u8()? as f32 * (360.0 / 256.0);
    let _flags = if cursor.remaining() > 0 { cursor.u8()? } else { 0 };
    let yaw = if yaw != 0.0 { yaw } else { head_yaw };
    Ok(Some(jp::EntityTeleport { id, x, y, z, yaw, pitch }))
}

/// Bedrock AddPlayer (0x0c, protocol 113) - minimal position/id parse.
pub fn parse_bedrock_add_player(body: &[u8]) -> Result<Option<jp::SpawnEntity>, String> {
    if body.first() != Some(&0x0c) {
        return Err("unexpected add player packet".to_owned());
    }
    let mut cursor = BedrockCursor::new(&body[1..]);
    let _uuid = cursor.uuid()?;
    let _username = cursor.string()?;
    let _entity_unique = cursor.signed_var_i64()?;
    let runtime_id = cursor.entity_runtime_id()?;
    let x = cursor.f32_le()? as f64;
    let y = cursor.f32_le()? as f64;
    let z = cursor.f32_le()? as f64;
    let _motion_x = cursor.f32_le()?;
    let _motion_y = cursor.f32_le()?;
    let _motion_z = cursor.f32_le()?;
    let pitch = cursor.f32_le()?;
    let yaw = cursor.f32_le()?;
    let _head_yaw = cursor.f32_le()?;
    Ok(Some(jp::SpawnEntity {
        id: runtime_id,
        uuid: String::new(),
        kind: "player".to_owned(),
        x,
        y,
        z,
        yaw,
        pitch,
    }))
}

/// Bedrock AddEntity (0x0d, protocol 113) - minimal position/id parse.
pub fn parse_bedrock_add_entity(body: &[u8]) -> Result<Option<jp::SpawnEntity>, String> {
    if body.first() != Some(&0x0d) {
        return Err("unexpected add entity packet".to_owned());
    }
    let mut cursor = BedrockCursor::new(&body[1..]);
    let _entity_unique = cursor.signed_var_i64()?;
    let runtime_id = cursor.entity_runtime_id()?;
    let kind_id = cursor.unsigned_var_u32()?;
    let x = cursor.f32_le()? as f64;
    let y = cursor.f32_le()? as f64;
    let z = cursor.f32_le()? as f64;
    let _motion_x = cursor.f32_le()?;
    let _motion_y = cursor.f32_le()?;
    let _motion_z = cursor.f32_le()?;
    let pitch = cursor.f32_le()?;
    let yaw = cursor.f32_le()?;
    Ok(Some(jp::SpawnEntity {
        id: runtime_id,
        uuid: String::new(),
        kind: format!("bedrock:{kind_id}"),
        x,
        y,
        z,
        yaw,
        pitch,
    }))
}

fn encode_bedrock_var_i32(value: i32) -> Vec<u8> {
    let zigzag = ((value << 1) ^ (value >> 31)) as u32;
    encode_bedrock_var_u32(zigzag)
}

fn encode_bedrock_var_u32(value: u32) -> Vec<u8> {
    let mut v = value;
    let mut out = Vec::new();
    loop {
        let mut byte = (v & 0x7f) as u8;
        v >>= 7;
        if v != 0 {
            byte |= 0x80;
            out.push(byte);
        } else {
            out.push(byte);
            break;
        }
    }
    out
}

fn encode_bedrock_string_bytes(value: &str) -> Vec<u8> {
    let mut out = encode_bedrock_var_u32(value.len() as u32);
    out.extend_from_slice(value.as_bytes());
    out
}

#[cfg(test)]
fn test_bedrock_start_game(runtime_id: i64) -> Vec<u8> {
    let mut out = vec![0x0b];
    out.extend_from_slice(&encode_bedrock_var_i32(1)); // unique
    out.extend_from_slice(&encode_bedrock_var_i32(runtime_id as i32));
    out.extend_from_slice(&encode_bedrock_var_u32(0)); // gamemode
    out.extend_from_slice(&0.0f32.to_le_bytes());
    out.extend_from_slice(&64.0f32.to_le_bytes());
    out.extend_from_slice(&0.0f32.to_le_bytes());
    out.extend_from_slice(&0.0f32.to_le_bytes());
    out.extend_from_slice(&0.0f32.to_le_bytes());
    out.extend_from_slice(&encode_bedrock_var_u32(0)); // seed
    out.extend_from_slice(&encode_bedrock_var_u32(0)); // dimension
    out.extend_from_slice(&encode_bedrock_var_u32(1)); // generator
    out.extend_from_slice(&encode_bedrock_var_u32(0)); // world gamemode
    out.extend_from_slice(&encode_bedrock_var_u32(1)); // difficulty
    out.extend_from_slice(&encode_bedrock_var_i32(0)); // spawn x
    out.extend_from_slice(&encode_bedrock_var_u32(64)); // spawn y
    out.extend_from_slice(&encode_bedrock_var_i32(0)); // spawn z
    out.push(0); // hasAchievementsDisabled
    out.extend_from_slice(&encode_bedrock_var_i32(0)); // dayCycle
    out.push(0); // edu
    out.push(0); // rain
    out.extend_from_slice(&0.0f32.to_le_bytes());
    out.extend_from_slice(&0.0f32.to_le_bytes());
    out.push(0); // multiplayer
    out.push(0); // lan broadcast
    out.push(0); // xbox live
    out.push(0); // commands
    out.push(0); // texture required
    out.extend_from_slice(&encode_bedrock_var_u32(0)); // game rules
    out.push(0); // bonus chest
    out.push(0); // trust players
    out.extend_from_slice(&encode_bedrock_var_i32(0)); // default permission
    out.extend_from_slice(&encode_bedrock_var_i32(4)); // xbox live broadcast mode
    out.extend_from_slice(&encode_bedrock_string_bytes("")); // level id
    out.extend_from_slice(&encode_bedrock_string_bytes("world")); // world name
    out.extend_from_slice(&encode_bedrock_string_bytes("")); // premium world template
    out.push(0); // unknown bool
    out.extend_from_slice(&0i64.to_le_bytes()); // current tick
    out.extend_from_slice(&encode_bedrock_var_i32(0)); // enchantment seed
    out
}

#[cfg(test)]
fn test_bedrock_full_chunk(chunk_x: i32, chunk_z: i32, block_id: u8) -> Vec<u8> {
    let mut payload = Vec::new();
    payload.push(1); // subchunk count
    payload.push(0); // version
    payload.extend(std::iter::repeat(block_id).take(4096));
    payload.extend(std::iter::repeat(0u8).take(2048)); // meta
    payload.extend(std::iter::repeat(0xffu8).take(2048)); // sky
    payload.extend(std::iter::repeat(0u8).take(2048)); // block light
    payload.extend(std::iter::repeat(0u8).take(512)); // height map i16
    payload.extend(std::iter::repeat(1u8).take(256)); // biomes
    payload.push(0); // border block count
    payload.extend_from_slice(&encode_bedrock_var_u32(0)); // extra data count
    let mut out = vec![0x3a];
    out.extend_from_slice(&encode_bedrock_var_i32(chunk_x));
    out.extend_from_slice(&encode_bedrock_var_i32(chunk_z));
    out.extend_from_slice(&encode_bedrock_var_u32(payload.len() as u32));
    out.extend_from_slice(&payload);
    out
}

#[cfg(test)]
fn test_bedrock_move_player(id: i64, x: f32, y: f32, z: f32) -> Vec<u8> {
    let mut out = vec![0x13];
    out.extend_from_slice(&encode_bedrock_var_i32(id as i32));
    out.extend_from_slice(&x.to_le_bytes());
    out.extend_from_slice(&y.to_le_bytes());
    out.extend_from_slice(&z.to_le_bytes());
    out.extend_from_slice(&0.0f32.to_le_bytes()); // pitch
    out.extend_from_slice(&90.0f32.to_le_bytes()); // yaw
    out.extend_from_slice(&90.0f32.to_le_bytes()); // head yaw
    out.push(0); // mode
    out.push(1); // on ground
    out.extend_from_slice(&encode_bedrock_var_i32(0)); // riding eid
    out
}

#[cfg(test)]
fn test_bedrock_move_entity(id: i64, x: f32, y: f32, z: f32) -> Vec<u8> {
    let mut out = vec![0x12];
    out.extend_from_slice(&encode_bedrock_var_i32(id as i32));
    out.extend_from_slice(&x.to_le_bytes());
    out.extend_from_slice(&y.to_le_bytes());
    out.extend_from_slice(&z.to_le_bytes());
    out.push(0); // pitch byte
    out.push(64); // yaw byte
    out.push(64); // head yaw byte
    out.push(0); // flags
    out
}

#[cfg(test)]
fn test_bedrock_add_entity(id: i64, kind: u32, x: f32, y: f32, z: f32) -> Vec<u8> {
    let mut out = vec![0x0d];
    out.extend_from_slice(&encode_bedrock_var_i32(id as i32)); // unique
    out.extend_from_slice(&encode_bedrock_var_i32(id as i32)); // runtime
    out.extend_from_slice(&encode_bedrock_var_u32(kind));
    out.extend_from_slice(&x.to_le_bytes());
    out.extend_from_slice(&y.to_le_bytes());
    out.extend_from_slice(&z.to_le_bytes());
    out.extend_from_slice(&0.0f32.to_le_bytes());
    out.extend_from_slice(&0.0f32.to_le_bytes());
    out.extend_from_slice(&0.0f32.to_le_bytes());
    out.extend_from_slice(&0.0f32.to_le_bytes());
    out.extend_from_slice(&0.0f32.to_le_bytes());
    out.extend_from_slice(&encode_bedrock_var_u32(0)); // attributes
    out.extend_from_slice(&encode_bedrock_var_u32(0)); // metadata
    out.extend_from_slice(&encode_bedrock_var_u32(0)); // links
    out
}

#[cfg(test)]
fn test_bedrock_remove_entity(id: i64) -> Vec<u8> {
    let mut out = vec![0x0e];
    out.extend_from_slice(&encode_bedrock_var_i32(id as i32));
    out
}

#[cfg(test)]
fn test_bedrock_set_time(time: i32) -> Vec<u8> {
    let mut out = vec![0x0a];
    out.extend_from_slice(&encode_bedrock_var_i32(time));
    out.push(1);
    out
}

#[cfg(test)]
fn test_bedrock_update_block(x: i32, y: i32, z: i32, block_id: u32, data: u32) -> Vec<u8> {
    let mut out = vec![0x16];
    out.extend_from_slice(&encode_bedrock_var_i32(x));
    out.extend_from_slice(&encode_bedrock_var_u32(y as u32));
    out.extend_from_slice(&encode_bedrock_var_i32(z));
    out.extend_from_slice(&encode_bedrock_var_u32(block_id));
    out.extend_from_slice(&encode_bedrock_var_u32((0x02 << 4) | (data & 0x0f)));
    out
}

#[cfg(test)]
fn test_bedrock_player_list_add(name: &str, entity_id: i64) -> Vec<u8> {
    let mut out = vec![0x3f, 0x00]; // add
    out.extend_from_slice(&encode_bedrock_var_u32(1));
    out.extend_from_slice(&[1u8; 16]); // uuid
    out.extend_from_slice(&encode_bedrock_var_i32(entity_id as i32));
    out.extend_from_slice(&encode_bedrock_string_bytes(name));
    out.extend_from_slice(&encode_bedrock_string_bytes("")); // skin id
    out.extend_from_slice(&encode_bedrock_var_u32(0)); // skin bytes
    out.extend_from_slice(&encode_bedrock_var_u32(0)); // cape bytes
    out.extend_from_slice(&encode_bedrock_string_bytes("")); // model
    out.extend_from_slice(&encode_bedrock_string_bytes("")); // geom name
    out.extend_from_slice(&encode_bedrock_string_bytes("")); // geom data
    out.extend_from_slice(&encode_bedrock_string_bytes("")); // xuid
    out
}

/// Bedrock PlayerList (0x3f, protocol 113).
pub fn parse_bedrock_player_list(body: &[u8]) -> Result<BedrockPlayerListDelta, String> {
    if body.first() != Some(&0x3f) {
        return Err("unexpected player list packet".to_owned());
    }
    let mut cursor = BedrockCursor::new(&body[1..]);
    let action = cursor.u8()?;
    let count = cursor.unsigned_var_u32()? as usize;
    let mut delta = BedrockPlayerListDelta { joined: Vec::new(), left: Vec::new() };
    for _ in 0..count {
        let uuid = cursor.uuid()?;
        if action == 0 {
            let entity_id = cursor.entity_runtime_id()?;
            let name = cursor.string()?;
            let _skin_id = cursor.string()?;
            let _skin = cursor.bytes()?;
            let _cape = cursor.bytes()?;
            let _model = cursor.string()?;
            let _geom_name = cursor.string()?;
            let _geom_data = cursor.string()?;
            let _xuid = cursor.string()?;
            delta.joined.push(BedrockPlayerListEntry { name, entity_id });
        } else {
            delta.left.push(uuid);
        }
    }
    Ok(delta)
}

/// Bedrock FullChunkData (0x3a, protocol 113). Parses the legacy 1.1.x
/// subchunk format: count + 16 subchunks (ids+data+skylight+blocklight), then
/// 256 height bytes, 256 biomes, border block count, extra data, and NBT tiles.
pub fn parse_bedrock_full_chunk(body: &[u8]) -> Result<Option<jp::JavaChunk>, String> {
    if body.first() != Some(&0x3a) {
        return Err("unexpected full chunk data packet".to_owned());
    }
    let mut cursor = BedrockCursor::new(&body[1..]);
    let chunk_x = cursor.signed_var_i32()?;
    let chunk_z = cursor.signed_var_i32()?;
    let data = cursor.bytes()?;
    let mut data_cursor = BedrockCursor::new(&data);
    if data_cursor.remaining() < 1 {
        return Ok(None);
    }
    let subchunk_count = data_cursor.u8()? as usize;
    let mut chunk = WorldChunk::new(chunk_x, chunk_z);
    let mut block_entities = Vec::new();

    for section_y in 0..subchunk_count.min(16) {
        if data_cursor.remaining() < 1 {
            break;
        }
        let version = data_cursor.u8()?;
        if version != 0 {
            // Unknown/newer subchunk format; stop rather than misparse.
            break;
        }
        if data_cursor.remaining() < 4096 + 2048 + 2048 + 2048 {
            break;
        }
        let ids = data_cursor.take(4096)?;
        let meta = data_cursor.take(2048)?;
        let sky = data_cursor.take(2048)?;
        let block_light = data_cursor.take(2048)?;
        let base_y = section_y as i32 * 16;
        for y in 0..16 {
            for z in 0..16 {
                for x in 0..16 {
                    let index = (x << 8) | (z << 4) | y;
                    let id = ids[index] as u16;
                    let nibble_index = (x << 7) | (z << 3) | (y >> 1);
                    let nibble_byte = meta[nibble_index];
                    let data_nibble = if (y & 1) == 0 { nibble_byte & 0x0f } else { nibble_byte >> 4 };
                    let sky_byte = sky[nibble_index];
                    let sky_nibble = if (y & 1) == 0 { sky_byte & 0x0f } else { sky_byte >> 4 };
                    let light_byte = block_light[nibble_index];
                    let light_nibble = if (y & 1) == 0 { light_byte & 0x0f } else { light_byte >> 4 };
                    let wy = base_y + y as i32;
                    chunk.set_block_parts(x as i32, wy, z as i32, id, data_nibble as u16);
                    let linear = crate::save::block_index(x as i32, wy, z as i32);
                    chunk.sky_light[linear] = sky_nibble;
                    chunk.block_light[linear] = light_nibble;
                }
            }
        }
    }

    if data_cursor.remaining() >= 512 {
        let _height_map = data_cursor.take(512)?; // 256 little-endian i16 heights in 1.1.x
    }
    if data_cursor.remaining() >= 256 {
        let biomes = data_cursor.take(256)?;
        chunk.biomes.copy_from_slice(biomes);
    }
    if data_cursor.remaining() >= 1 {
        let border_count = data_cursor.u8()? as usize;
        let skip = border_count.saturating_mul(1);
        if data_cursor.remaining() >= skip {
            let _ = data_cursor.take(skip)?;
        }
    }
    if data_cursor.remaining() > 0 {
        if let Ok(extra_count) = data_cursor.unsigned_var_u32() {
            for _ in 0..extra_count {
                if data_cursor.remaining() < 4 { break; }
                let _ = data_cursor.signed_var_i32();
                if data_cursor.remaining() < 2 { break; }
                let _ = data_cursor.u16_le();
            }
        }
    }
    // Remaining bytes may contain NBT tile entities.
    while data_cursor.remaining() > 0 {
        let start = data_cursor.offset;
        match crate::save::parse_nbt_with_consumed(&data_cursor.data[start..]) {
            Ok((nbt, used)) => {
                data_cursor.offset += used;
                let x = nbt.get("x").and_then(crate::save::Nbt::as_i32).unwrap_or(chunk_x * 16);
                let y = nbt.get("y").and_then(crate::save::Nbt::as_i32).unwrap_or(0);
                let z = nbt.get("z").and_then(crate::save::Nbt::as_i32).unwrap_or(chunk_z * 16);
                block_entities.push((x, y, z, nbt));
            }
            Err(_) => break,
        }
    }

    Ok(Some(jp::JavaChunk { chunk, block_entities }))
}

/// Open a Java TCP session, send handshake/login start and read through Join
/// Game. Servers requesting encryption fail clearly; the ECDH/AES-CFB8 switch
/// is tracked separately and is never faked here.
pub fn java_login_stream(
    session: &NetworkSession,
) -> Result<(TcpStream, JavaLogin, JavaJoin), String> {
    let target = resolve(session)?;
    supported_java_protocol(session.protocol).map_err(|e| e.to_string())?;
    let mut stream = TcpStream::connect_timeout(&target, Duration::from_secs(2))
        .map_err(|e| e.to_string())?;
    stream.set_read_timeout(Some(Duration::from_secs(2))).ok();
    stream.set_write_timeout(Some(Duration::from_secs(2))).ok();
    stream.write_all(&java_handshake(&session.host, session.port, session.protocol, 2))
        .map_err(|e| e.to_string())?;
    stream.write_all(&java_login_start(&session.username))
        .map_err(|e| e.to_string())?;

    let join_id = if session.protocol == JAVA_PROTOCOL_1_12_2 { 0x23 } else { 0x01 };
    let mut login: Option<JavaLogin> = None;
    for _ in 0..16 {
        let body = read_java_packet(&mut stream)?;
        match body.first().copied() {
            Some(0x00) => {
                return Err(format!("Java login disconnected: {}", parse_java_disconnect(&body)?));
            }
            Some(0x01) => {
                return Err("Java encryption request is not implemented in this rebuild".to_owned());
            }
            Some(0x02) => login = Some(parse_java_login_success(&body)?),
            Some(0x03) => continue, // Set Compression; length prefixes stay VarInt.
            Some(id) if id == join_id && login.is_some() => {
                let join = parse_java_join_game(&body, session.protocol)?;
                return Ok((stream, login.expect("login"), join));
            }
            _ => continue,
        }
    }
    Err("Java login ended before Join Game".to_owned())
}

/// Compatibility wrapper used by the handshake probes and host tests.
pub fn java_login(session: &NetworkSession) -> Result<JavaLogin, String> {
    java_login_stream(session).map(|(_, login, _)| login)
}

fn read_java_packet(stream: &mut TcpStream) -> Result<Vec<u8>, String> {
    let mut length = 0u32;
    for index in 0..5 {
        let mut byte = [0u8; 1];
        stream.read_exact(&mut byte).map_err(|e| e.to_string())?;
        length |= ((byte[0] & 0x7f) as u32) << (7 * index);
        if byte[0] & 0x80 == 0 {
            break;
        }
        if index == 4 {
            return Err("invalid VarInt length".to_owned());
        }
    }
    let mut body = vec![0u8; length as usize];
    stream.read_exact(&mut body).map_err(|e| e.to_string())?;
    Ok(body)
}

/// Extract the MOTD from a 1.12.2 status response. Both the legacy string form
/// and the modern `{text: ...}` object are accepted.
pub fn parse_java_status(body: &[u8]) -> Result<String, String> {
    if body.first() != Some(&0x00) {
        return Err("unexpected status packet".to_owned());
    }
    let text = std::str::from_utf8(&body[1..]).map_err(|e| e.to_string())?;
    let response = crate::json::parse(text)?;
    let description = response.get("description").ok_or("missing description")?;
    if let Some(value) = description.as_str() {
        return Ok(value.to_owned());
    }
    if let Some(value) = description.get("text").and_then(crate::json::Json::as_str) {
        if !value.is_empty() {
            return Ok(value.to_owned());
        }
    }
    if let Some(items) = description.get("extra").and_then(crate::json::Json::as_array) {
        let joined: String = items
            .iter()
            .filter_map(|item| item.get("text").and_then(crate::json::Json::as_str))
            .collect();
        if !joined.is_empty() {
            return Ok(joined);
        }
    }
    Err("unreadable status description".to_owned())
}

fn now_ms() -> u64 {
    SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .unwrap_or_default()
        .as_millis() as u64
}

/// Send a RakNet unconnected ping and parse the server-list reply. Used by the
/// server browser; the Lua bridge calls this when `g.worlds.enter` selects a
/// Bedrock address.
#[allow(dead_code)] // wired into the server browser in the next iteration
pub fn ping(address: &str) -> Result<UnconnectedPong, String> {
    let session = parse_address(address).map_err(|e| e.to_string())?;
    if session.java {
        return Err("Java servers use TCP handshake, not RakNet ping".to_owned());
    }
    let target = (session.host.as_str(), session.port)
        .to_socket_addrs()
        .map_err(|e| e.to_string())?
        .next()
        .ok_or_else(|| "address did not resolve".to_owned())?;
    let socket = UdpSocket::bind("0.0.0.0:0").map_err(|e| e.to_string())?;
    socket.set_read_timeout(Some(Duration::from_secs(2))).ok();
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .unwrap_or_default()
        .as_millis() as u64;
    socket.send_to(&unconnected_ping(now, 0), target).map_err(|e| e.to_string())?;
    let mut buffer = [0u8; 2048];
    let (read, _) = socket.recv_from(&mut buffer).map_err(|e| e.to_string())?;
    parse_unconnected_pong(&buffer[..read]).map_err(|e| e.to_string())
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct UnconnectedPong {
    pub time: u64,
    pub server_guid: u64,
    pub server_id: String,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum NetworkError {
    TooShort { expected: usize, actual: usize },
    BadPacketId { expected: u8, actual: u8 },
    BadMagic,
    InvalidUtf8,
    UnsupportedJavaProtocol(i32),
    RakNet(String),
}

impl fmt::Display for NetworkError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "{self:?}")
    }
}

impl std::error::Error for NetworkError {}

fn be_u64(value: u64) -> [u8; 8] {
    value.to_be_bytes()
}

fn be_u16(value: u16) -> [u8; 2] {
    value.to_be_bytes()
}

/// RakNet `ID_UNCONNECTED_PING` (0x01) used by the server list and LAN discovery.
pub fn unconnected_ping(time_ms: u64, client_guid: u64) -> Vec<u8> {
    let mut out = Vec::with_capacity(34);
    out.push(0x01);
    out.extend_from_slice(&be_u64(time_ms));
    out.extend_from_slice(&RAKNET_MAGIC);
    out.extend_from_slice(&be_u64(client_guid));
    out
}

/// Parse `ID_UNCONNECTED_PONG` (0x1c). The trailing string is the semicolon
/// separated `MCPE;...` server description, e.g. `MCPE;MegaCraft LAN: ...`.
pub fn parse_unconnected_pong(data: &[u8]) -> Result<UnconnectedPong, NetworkError> {
    if data.len() < 35 {
        return Err(NetworkError::TooShort { expected: 35, actual: data.len() });
    }
    if data[0] != 0x1c {
        return Err(NetworkError::BadPacketId { expected: 0x1c, actual: data[0] });
    }
    if data[17..33] != RAKNET_MAGIC {
        return Err(NetworkError::BadMagic);
    }
    let time = u64::from_be_bytes(data[1..9].try_into().expect("8 bytes"));
    let server_guid = u64::from_be_bytes(data[9..17].try_into().expect("8 bytes"));
    let length = u16::from_be_bytes(data[33..35].try_into().expect("2 bytes")) as usize;
    if data.len() < 35 + length {
        return Err(NetworkError::TooShort { expected: 35 + length, actual: data.len() });
    }
    let server_id = std::str::from_utf8(&data[35..35 + length])
        .map_err(|_| NetworkError::InvalidUtf8)?
        .to_owned();
    Ok(UnconnectedPong { time, server_guid, server_id })
}

/// RakNet `ID_OPEN_CONNECTION_REQUEST_1`. `mtu` is inferred from the datagram
/// length; the trailing zeros probe the path MTU.
pub fn open_connection_request_1(mtu: usize, protocol_version: u8) -> Vec<u8> {
    let header = 1 + 16 + 1;
    let mut out = Vec::with_capacity(mtu.max(header));
    out.push(0x05);
    out.extend_from_slice(&RAKNET_MAGIC);
    out.push(protocol_version);
    out.resize(mtu.max(header), 0);
    out
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct OpenConnectionReply1 {
    pub server_guid: u64,
    pub mtu: u16,
}

pub fn open_connection_reply_1(server_guid: u64, cookie: Option<u32>, mtu: u16) -> Vec<u8> {
    let mut out = vec![0x06];
    out.extend_from_slice(&RAKNET_MAGIC);
    out.extend_from_slice(&be_u64(server_guid));
    out.push(cookie.is_some() as u8);
    if let Some(cookie) = cookie {
        out.extend_from_slice(&cookie.to_be_bytes());
    }
    out.extend_from_slice(&be_u16(mtu));
    out
}

pub fn parse_open_connection_reply_1(data: &[u8]) -> Result<OpenConnectionReply1, NetworkError> {
    if data.first() != Some(&0x06) {
        return Err(NetworkError::BadPacketId {
            expected: 0x06,
            actual: data.first().copied().unwrap_or(0),
        });
    }
    if data.len() < 26 {
        return Err(NetworkError::TooShort { expected: 26, actual: data.len() });
    }
    if data[1..17] != RAKNET_MAGIC {
        return Err(NetworkError::BadMagic);
    }
    let server_guid = u64::from_be_bytes(data[17..25].try_into().expect("8 bytes"));
    let mut offset = 26;
    if data[25] != 0 {
        if data.len() < offset + 4 {
            return Err(NetworkError::TooShort { expected: offset + 4, actual: data.len() });
        }
        offset += 4;
    }
    if data.len() < offset + 2 {
        return Err(NetworkError::TooShort { expected: offset + 2, actual: data.len() });
    }
    let mtu = u16::from_be_bytes(data[offset..offset + 2].try_into().expect("2 bytes"));
    Ok(OpenConnectionReply1 { server_guid, mtu })
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct OpenConnectionReply2 {
    pub server_guid: u64,
    pub cookie: u16,
    pub mtu: u16,
}

/// RakNet `ID_OPEN_CONNECTION_REPLY_2` (0x08). The cookie is echoed from the
/// server's choice; MegaCraft's legacy bridge uses the non-secure layout.
pub fn open_connection_reply_2(server_guid: u64, cookie: u16, mtu: u16) -> Vec<u8> {
    let mut out = vec![0x08];
    out.extend_from_slice(&RAKNET_MAGIC);
    out.extend_from_slice(&be_u64(server_guid));
    out.extend_from_slice(&be_u16(cookie));
    out.extend_from_slice(&be_u16(mtu));
    out
}

pub fn parse_open_connection_reply_2(data: &[u8]) -> Result<OpenConnectionReply2, NetworkError> {
    if data.first() != Some(&0x08) {
        return Err(NetworkError::BadPacketId { expected: 0x08, actual: data.first().copied().unwrap_or(0) });
    }
    if data.len() < 29 {
        return Err(NetworkError::TooShort { expected: 29, actual: data.len() });
    }
    if data[1..17] != RAKNET_MAGIC {
        return Err(NetworkError::BadMagic);
    }
    Ok(OpenConnectionReply2 {
        server_guid: u64::from_be_bytes(data[17..25].try_into().expect("8 bytes")),
        cookie: u16::from_be_bytes(data[25..27].try_into().expect("2 bytes")),
        mtu: u16::from_be_bytes(data[27..29].try_into().expect("2 bytes")),
    })
}

/// RakNet ACK (`0xc0`) for one received datagram sequence.
pub fn encode_ack(sequence: u32) -> Vec<u8> {
    let mut out = vec![0xc0, 1];
    out.extend_from_slice(&triad_le(sequence));
    out
}

/// Parse the single-sequence ACKs produced by `encode_ack`. Ranges are not
/// emitted by this rebuild and are deliberately rejected.
pub fn parse_ack(data: &[u8]) -> Result<Vec<u32>, NetworkError> {
    if data.first() != Some(&0xc0) {
        return Err(NetworkError::BadPacketId { expected: 0xc0, actual: data.first().copied().unwrap_or(0) });
    }
    if data.len() < 2 {
        return Err(NetworkError::TooShort { expected: 2, actual: data.len() });
    }
    let mut offset = 2;
    let mut sequences = Vec::with_capacity(data[1] as usize);
    for _ in 0..data[1] {
        if data.len() < offset + 3 {
            return Err(NetworkError::TooShort { expected: offset + 3, actual: data.len() });
        }
        let mut sequence = data[offset] as u32;
        sequence |= (data[offset + 1] as u32) << 8;
        sequence |= (data[offset + 2] as u32) << 16;
        offset += 3;
        if data[offset - 1] & 0x80 != 0 {
            return Err(NetworkError::RakNet("ACK ranges are not supported".to_owned()));
        }
        sequences.push(sequence);
    }
    Ok(sequences)
}

fn system_addresses() -> Vec<u8> {
    let mut out = Vec::with_capacity(20 * 7);
    let zero = IpAddr::V4(std::net::Ipv4Addr::new(0, 0, 0, 0));
    for _ in 0..20 {
        out.extend_from_slice(&encode_address(&zero, 0));
    }
    out
}

/// RakNet `ID_CONNECTION_REQUEST_ACCEPTED` (0x10) with the client address and
/// the 20 internal system addresses used by the legacy Bedrock handshake.
pub fn connection_request_accepted(
    client_ip: &IpAddr,
    client_port: u16,
    request_time: u64,
    accepted_time: u64,
) -> Vec<u8> {
    let mut out = vec![0x10];
    out.extend_from_slice(&encode_address(client_ip, client_port));
    out.extend_from_slice(&system_addresses());
    out.extend_from_slice(&be_u64(request_time));
    out.extend_from_slice(&be_u64(accepted_time));
    out
}

pub fn parse_connection_request_accepted(data: &[u8]) -> Result<(u64, u64), NetworkError> {
    if data.first() != Some(&0x10) {
        return Err(NetworkError::BadPacketId { expected: 0x10, actual: data.first().copied().unwrap_or(0) });
    }
    if data.len() < 17 {
        return Err(NetworkError::TooShort { expected: 17, actual: data.len() });
    }
    let offset = data.len() - 16;
    Ok((
        u64::from_be_bytes(data[offset..offset + 8].try_into().expect("8 bytes")),
        u64::from_be_bytes(data[offset + 8..].try_into().expect("8 bytes")),
    ))
}

/// RakNet `ID_NEW_INCOMING_CONNECTION` (0x13), sent after the accepted reply so
/// the peer considers the connection usable before the Login packet.
pub fn new_incoming_connection(
    client_ip: &IpAddr,
    client_port: u16,
    request_time: u64,
    accepted_time: u64,
) -> Vec<u8> {
    let mut out = vec![0x13];
    out.extend_from_slice(&encode_address(client_ip, client_port));
    out.extend_from_slice(&system_addresses());
    out.extend_from_slice(&be_u64(request_time));
    out.extend_from_slice(&be_u64(accepted_time));
    out
}

/// Bedrock protocol 113 `Login` packet body. The JWT payloads are supplied by
/// the caller; no ES384 signing claim is made for this rebuild.
pub fn bedrock_login_packet(protocol: i32, chain_json: &str, client_json: &str) -> Vec<u8> {
    let mut payload = encode_varint(chain_json.len() as i32);
    payload.extend_from_slice(chain_json.as_bytes());
    payload.extend_from_slice(&encode_varint(client_json.len() as i32));
    payload.extend_from_slice(client_json.as_bytes());
    let mut out = vec![0x01];
    out.extend_from_slice(&(protocol as u32).to_le_bytes());
    out.push(0);
    out.extend_from_slice(&encode_varint(payload.len() as i32));
    out.extend_from_slice(&payload);
    out
}

fn json_object(fields: &[(&str, crate::json::Json)]) -> crate::json::Json {
    crate::json::Json::Object(
        fields
            .iter()
            .map(|(key, value)| ((*key).to_owned(), value.clone()))
            .collect::<BTreeMap<_, _>>(),
    )
}

/// Deterministic offline login fixtures. Real servers require signed ES384
/// chains and an ECDH/AES-CFB8 handshake; neither is faked here. The layout is
/// byte-compatible so local/offline peers can exercise the full handshake.
pub fn bedrock_offline_login_fixtures(
    username: &str,
    server_address: &str,
    client_random_id: u64,
) -> (String, String) {
    let chain_token = format!("offline-chain.{username}");
    let chain = json_object(&[(
        "chain",
        crate::json::Json::Array(vec![crate::json::Json::String(chain_token)]),
    )])
    .to_json_string();
    let client = json_object(&[
        ("ADRole", crate::json::Json::String("2".to_owned())),
        ("ClientRandomId", crate::json::Json::String(client_random_id.to_string())),
        ("CurrentInputMode", crate::json::Json::String("2".to_owned())),
        ("DefaultInputMode", crate::json::Json::String("2".to_owned())),
        ("DeviceModel", crate::json::Json::String("MegaCraft-OpenSource".to_owned())),
        ("DeviceOS", crate::json::Json::String("1".to_owned())),
        ("GameVersion", crate::json::Json::String("1.1.5".to_owned())),
        ("GuiScale", crate::json::Json::String("0".to_owned())),
        ("LanguageCode", crate::json::Json::String("en_US".to_owned())),
        ("ServerAddress", crate::json::Json::String(server_address.to_owned())),
        ("SkinData", crate::json::Json::String(String::new())),
        ("SkinId", crate::json::Json::String("Standard_Custom".to_owned())),
        ("TenantId", crate::json::Json::String(String::new())),
        ("UIProfile", crate::json::Json::String("1".to_owned())),
    ])
    .to_json_string();
    (chain, client)
}

/// Parse Bedrock `Play Status` (packet 0x02 inside a batch). Zero means login
/// success; the remaining values mirror the protocol's failure reasons.
pub fn parse_bedrock_play_status(data: &[u8]) -> Result<i32, NetworkError> {
    if data.first() != Some(&0x02) {
        return Err(NetworkError::BadPacketId { expected: 0x02, actual: data.first().copied().unwrap_or(0) });
    }
    if data.len() < 5 {
        return Err(NetworkError::TooShort { expected: 5, actual: data.len() });
    }
    Ok(i32::from_be_bytes(data[1..5].try_into().expect("4 bytes")))
}

fn frame_bodies(data: &[u8]) -> Result<Vec<Vec<u8>>, String> {
    Ok(parse_frame_set(data)
        .map_err(|error| error.to_string())?
        .frames
        .into_iter()
        .map(|frame| frame.body)
        .collect())
}

/// RakNet address structure: IPv4 octets are bitwise inverted and the port is
/// big-endian; IPv6 carries the address family as a little-endian `u16`.
pub fn encode_address(ip: &IpAddr, port: u16) -> Vec<u8> {
    match ip {
        IpAddr::V4(v4) => {
            let mut out = vec![4];
            out.extend(v4.octets().iter().map(|octet| !octet));
            out.extend_from_slice(&be_u16(port));
            out
        }
        IpAddr::V6(v6) => {
            let mut out = vec![6];
            out.extend_from_slice(&23u16.to_le_bytes());
            out.extend_from_slice(&be_u16(port));
            out.extend_from_slice(&[0u8; 4]);
            out.extend_from_slice(&v6.octets());
            out.extend_from_slice(&[0u8; 4]);
            out
        }
    }
}

/// RakNet `ID_OPEN_CONNECTION_REQUEST_2` (0x07). Security cookies are omitted:
/// the legacy MegaCraft bridge uses the non-secure layout.
pub fn open_connection_request_2(
    server_ip: &IpAddr,
    server_port: u16,
    mtu: u16,
    client_guid: u64,
) -> Vec<u8> {
    let mut out = vec![0x07];
    out.extend_from_slice(&RAKNET_MAGIC);
    out.extend_from_slice(&encode_address(server_ip, server_port));
    out.extend_from_slice(&be_u16(mtu));
    out.extend_from_slice(&be_u64(client_guid));
    out
}

fn triad_le(value: u32) -> [u8; 3] {
    [value as u8, (value >> 8) as u8, (value >> 16) as u8]
}

fn read_triad_le(data: &[u8], offset: &mut usize) -> Result<u32, NetworkError> {
    if data.len() < *offset + 3 {
        return Err(NetworkError::TooShort { expected: *offset + 3, actual: data.len() });
    }
    let value = data[*offset] as u32
        | ((data[*offset + 1] as u32) << 8)
        | ((data[*offset + 2] as u32) << 16);
    *offset += 3;
    Ok(value)
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Frame {
    pub reliability: u8,
    pub body: Vec<u8>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct FrameSet {
    pub sequence: u32,
    pub frames: Vec<Frame>,
}

/// Build one reliable-ordered RakNet frame set. Game batches and connection
/// control messages use this format; reliability 3 means "reliable + ordered".
pub fn frame_set(sequence: u32, body: &[u8], reliability: u8) -> Vec<u8> {
    let mut out = vec![0x84];
    out.extend_from_slice(&triad_le(sequence));
    out.push((reliability & 7) << 5);
    out.extend_from_slice(&((body.len() * 8) as u16).to_be_bytes());
    if matches!(reliability, 2 | 3 | 4 | 6 | 7) {
        out.extend_from_slice(&triad_le(0)); // reliable message index
    }
    if matches!(reliability, 1 | 4) {
        out.extend_from_slice(&triad_le(0)); // sequenced index
    }
    if matches!(reliability, 3 | 4 | 7) {
        out.extend_from_slice(&triad_le(0)); // ordered index
        out.push(0); // order channel
    }
    out.extend_from_slice(body);
    out
}

/// Decode a frame set (ACK/NACK datagrams are rejected). Split frames are
/// reassembled only within one datagram, which covers the small control packets
/// used by this port; larger game batches stay untouched for a later phase.
pub fn parse_frame_set(data: &[u8]) -> Result<FrameSet, NetworkError> {
    if data.first().map(|id| id & 0xe0) != Some(0x80) {
        return Err(NetworkError::BadPacketId {
            expected: 0x84,
            actual: data.first().copied().unwrap_or(0),
        });
    }
    let mut offset = 1;
    let sequence = read_triad_le(data, &mut offset)?;
    let mut frames = Vec::new();
    while offset < data.len() {
        let flags = data[offset];
        offset += 1;
        let reliability = flags >> 5;
        let split = flags & 0x10 != 0;
        if data.len() < offset + 2 {
            return Err(NetworkError::TooShort { expected: offset + 2, actual: data.len() });
        }
        let bits = u16::from_be_bytes(data[offset..offset + 2].try_into().expect("2 bytes")) as usize;
        offset += 2;
        if matches!(reliability, 2 | 3 | 4 | 6 | 7) {
            read_triad_le(data, &mut offset)?;
        }
        if matches!(reliability, 1 | 4) {
            read_triad_le(data, &mut offset)?;
        }
        if matches!(reliability, 3 | 4 | 7) {
            read_triad_le(data, &mut offset)?;
            if data.len() <= offset {
                return Err(NetworkError::TooShort { expected: offset + 1, actual: data.len() });
            }
            offset += 1; // order channel
        }
        if split {
            if data.len() < offset + 10 {
                return Err(NetworkError::TooShort { expected: offset + 10, actual: data.len() });
            }
            offset += 10; // compound size, compound id, fragment index
        }
        let length = (bits + 7) / 8;
        if data.len() < offset + length {
            return Err(NetworkError::TooShort { expected: offset + length, actual: data.len() });
        }
        frames.push(Frame { reliability, body: data[offset..offset + length].to_vec() });
        offset += length;
    }
    Ok(FrameSet { sequence, frames })
}

/// RakNet `ID_CONNECTION_REQUEST` (0x09), carried inside a connected frame.
pub fn connection_request(time_ms: u64, client_guid: u64, use_security: bool) -> Vec<u8> {
    let mut out = Vec::with_capacity(18);
    out.push(0x09);
    out.extend_from_slice(&be_u64(time_ms));
    out.extend_from_slice(&be_u64(client_guid));
    out.push(if use_security { 1 } else { 0 });
    out
}

/// Minecraft Java Edition VarInt (little-endian 7-bit groups).
pub fn encode_varint(value: i32) -> Vec<u8> {
    let mut value = value as u32;
    let mut out = Vec::with_capacity(5);
    loop {
        let mut byte = (value & 0x7f) as u8;
        value >>= 7;
        if value != 0 {
            byte |= 0x80;
        }
        out.push(byte);
        if value == 0 {
            return out;
        }
    }
}

/// Length-prefixed UTF-8 string used by Java packets.
pub fn encode_java_string(value: &str) -> Vec<u8> {
    let mut out = encode_varint(value.len() as i32);
    out.extend_from_slice(value.as_bytes());
    out
}

/// Java handshake packet (0x00, status/login next state).
pub fn java_handshake(host: &str, port: u16, protocol: i32, next_state: i32) -> Vec<u8> {
    let mut body = vec![0x00];
    body.extend_from_slice(&encode_varint(protocol));
    body.extend_from_slice(&encode_java_string(host));
    body.extend_from_slice(&be_u16(port));
    body.extend_from_slice(&encode_varint(next_state));
    java_packet(&body)
}

/// Java login start packet (0x00).
pub fn java_login_start(username: &str) -> Vec<u8> {
    let mut body = vec![0x00];
    body.extend_from_slice(&encode_java_string(username));
    java_packet(&body)
}

/// Length-prefix a Java packet body.
pub fn java_packet(body: &[u8]) -> Vec<u8> {
    let mut out = encode_varint(body.len() as i32);
    out.extend_from_slice(body);
    out
}

/// Bedrock batch frame (0xfe) with compression type `0`. The uncompressed
/// count + frames layout is deterministic on the host; `bedrock_batch_zlib`
/// produces the compressed type `2` form used by real servers.
pub fn bedrock_batch(packets: &[Vec<u8>]) -> Vec<u8> {
    let mut payload = vec![0u8]; // Bedrock compression type: none.
    payload.extend_from_slice(&encode_varint(packets.len() as i32));
    for packet in packets {
        payload.extend_from_slice(&encode_varint(packet.len() as i32));
        payload.extend_from_slice(packet);
    }
    let mut out = vec![0xfe];
    out.extend_from_slice(&encode_varint(payload.len() as i32));
    out.extend_from_slice(&payload);
    out
}

/// Build a zlib-compressed Bedrock batch, the form real protocol 113 servers
/// expect. `bedrock_batch` remains the deterministic uncompressed path used by
/// local/offline peers and byte-level codec tests.
pub fn bedrock_batch_zlib(packets: &[Vec<u8>]) -> Vec<u8> {
    let plain = bedrock_batch(packets);
    // Strip the 0xfe id and the uncompressed payload length, keeping only the
    // compression byte + packet count/frames that Bedrock actually compresses.
    let (_, length_bytes) = decode_varint(&plain[1..]).expect("own batch length");
    let mut payload = vec![2u8]; // Bedrock compression type: zlib.
    payload.extend_from_slice(&miniz_oxide::deflate::compress_to_vec_zlib(
        &plain[2 + length_bytes..],
        6,
    ));
    let mut out = vec![0xfe];
    out.extend_from_slice(&encode_varint(payload.len() as i32));
    out.extend_from_slice(&payload);
    out
}

/// Decode Bedrock batches with either compression type (`0` or `2`).
pub fn parse_bedrock_batch(data: &[u8]) -> Result<Vec<Vec<u8>>, NetworkError> {
    if data.first() != Some(&0xfe) {
        return Err(NetworkError::BadPacketId { expected: 0xfe, actual: data.first().copied().unwrap_or(0) });
    }
    let mut offset = 1;
    let (payload_length, used) = decode_varint(&data[offset..])?;
    offset += used;
    if data.len() < offset + payload_length as usize {
        return Err(NetworkError::TooShort {
            expected: offset + payload_length as usize,
            actual: data.len(),
        });
    }
    let payload = &data[offset..offset + payload_length as usize];
    let compression = payload.first().copied().unwrap_or(0xff);
    let uncompressed = match compression {
        0 => payload[1..].to_vec(),
        2 => miniz_oxide::inflate::decompress_to_vec_zlib_with_limit(&payload[1..], 1024 * 1024)
            .map_err(|_| NetworkError::RakNet("invalid zlib batch".to_owned()))?,
        other => {
            return Err(NetworkError::RakNet(format!(
                "unsupported Bedrock batch compression {other}"
            )))
        }
    };
    let mut offset = 0;
    let (count, used) = decode_varint(&uncompressed[offset..])?;
    offset += used;
    let mut packets = Vec::new();
    for _ in 0..count {
        let (length, used) = decode_varint(&uncompressed[offset..])?;
        offset += used;
        if uncompressed.len() < offset + length as usize {
            return Err(NetworkError::TooShort {
                expected: offset + length as usize,
                actual: uncompressed.len(),
            });
        }
        packets.push(uncompressed[offset..offset + length as usize].to_vec());
        offset += length as usize;
    }
    Ok(packets)
}

fn decode_varint(data: &[u8]) -> Result<(i32, usize), NetworkError> {
    let mut result: u32 = 0;
    for (index, &byte) in data.iter().enumerate().take(5) {
        result |= ((byte & 0x7f) as u32) << (7 * index);
        if byte & 0x80 == 0 {
            return Ok((result as i32, index + 1));
        }
    }
    Err(NetworkError::TooShort { expected: 5, actual: data.len() })
}

/// Check a protocol number against the versions the original accepts.
pub fn supported_java_protocol(protocol: i32) -> Result<(), NetworkError> {
    match protocol {
        JAVA_PROTOCOL_1_7_3 | JAVA_PROTOCOL_1_8_8 | JAVA_PROTOCOL_1_12_2 => Ok(()),
        other => Err(NetworkError::UnsupportedJavaProtocol(other)),
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::net::TcpListener;
    use std::thread;

    #[test]
    fn address_parsing_selects_transport() {
        let bedrock = parse_address("block-party.ru:19132").expect("bedrock");
        assert_eq!(bedrock.host, "block-party.ru");
        assert_eq!(bedrock.port, 19132);
        assert!(!bedrock.java);
        let default = parse_address("localhost").expect("default port");
        assert_eq!(default.port, 19132);
        let java = parse_address("mc.example.net:25565").expect("java");
        assert!(java.java);
        assert_eq!(java.protocol, JAVA_PROTOCOL_1_12_2);
    }

    #[test]
    fn raknet_ping_has_fixed_magic() {
        let ping = unconnected_ping(0x0102_0304_0506_0708, 0x1122_3344_5566_7788);
        assert_eq!(ping.len(), 33);
        assert_eq!(ping[0], 0x01);
        assert_eq!(&ping[9..25], &RAKNET_MAGIC);
        assert_eq!(&ping[1..9], &0x0102_0304_0506_0708u64.to_be_bytes());
        let request = open_connection_request_1(1400, 9);
        assert_eq!(request.len(), 1400);
        assert_eq!(request[0], 0x05);
        assert_eq!(&request[1..17], &RAKNET_MAGIC);
        assert_eq!(request[17], 9);
        let connect = connection_request(1, 2, false);
        assert_eq!(connect, vec![0x09, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 2, 0]);
    }

    #[test]
    fn bedrock_batch_zlib_round_trip() {
        let packets = vec![vec![0x02, 0xaa], vec![0xfe, 0x01, 0x02]];
        let batch = bedrock_batch_zlib(&packets);
        assert_eq!(batch[0], 0xfe);
        assert_eq!(batch[2], 2); // VarInt length is one byte for this payload.
        assert_eq!(parse_bedrock_batch(&batch).expect("zlib batch"), packets);
    }

    #[test]
    fn raknet_pong_round_trip() {
        let id = b"MCPE;MegaCraft LAN: test;137;0.14.3";
        let mut pong = vec![0x1cu8];
        pong.extend_from_slice(&555u64.to_be_bytes());
        pong.extend_from_slice(&42u64.to_be_bytes());
        pong.extend_from_slice(&RAKNET_MAGIC);
        pong.extend_from_slice(&(id.len() as u16).to_be_bytes());
        pong.extend_from_slice(id);
        let parsed = parse_unconnected_pong(&pong).expect("pong");
        assert_eq!(parsed.time, 555);
        assert_eq!(parsed.server_guid, 42);
        assert_eq!(parsed.server_id.as_bytes(), id);
    }

    #[test]
    fn java_codecs_match_wire_format() {
        assert_eq!(encode_varint(0), vec![0]);
        assert_eq!(encode_varint(127), vec![0x7f]);
        assert_eq!(encode_varint(128), vec![0x80, 0x01]);
        assert_eq!(encode_varint(340), vec![0xd4, 0x02]);
        let handshake = java_handshake("example.com", 25565, JAVA_PROTOCOL_1_12_2, 1);
        assert_eq!(handshake[0], 0x12); // 18-byte body
        assert_eq!(handshake[1], 0x00); // handshake packet id
        assert_eq!(handshake[2..4], [0xd4, 0x02]); // protocol 340
        assert_eq!(java_login_start("Steve")[0], 0x07);
        supported_java_protocol(JAVA_PROTOCOL_1_8_8).expect("1.8.8 supported");
        assert!(supported_java_protocol(999).is_err());
    }

    #[test]
    fn bedrock_batch_round_trip() {
        let packets = vec![vec![0x02, 0xaa], vec![0xfe, 0x01, 0x02]];
        let batch = bedrock_batch(&packets);
        assert_eq!(batch[0], 0xfe);
        assert_eq!(parse_bedrock_batch(&batch).expect("batch"), packets);
    }

    #[test]
    fn raknet_offline_handshake_codecs_round_trip() {
        let reply = open_connection_reply_1(0x1122_3344_5566_7788, Some(9), 1400);
        let parsed = parse_open_connection_reply_1(&reply).expect("reply 1");
        assert_eq!(parsed.server_guid, 0x1122_3344_5566_7788);
        assert_eq!(parsed.mtu, 1400);
        assert!(parse_open_connection_reply_1(&reply[..20]).is_err());

        let address = encode_address(&IpAddr::from([192, 168, 1, 2]), 19132);
        assert_eq!(address, vec![4, 63, 87, 254, 253, 0x4a, 0xbc]);
        let request = open_connection_request_2(
            &IpAddr::from([192, 168, 1, 2]),
            19132,
            1400,
            0x0102_0304_0506_0708,
        );
        assert_eq!(request[0], 0x07);
        assert_eq!(&request[17..24], &address);
        assert_eq!(&request[24..26], &1400u16.to_be_bytes());
    }

    #[test]
    fn raknet_reliable_frame_set_round_trip() {
        let body = [0xfe, 0x01, 0x02, 0x03];
        let datagram = frame_set(0x0102_03, &body, 3);
        let parsed = parse_frame_set(&datagram).expect("frame set");
        assert_eq!(parsed.sequence, 0x0102_03);
        assert_eq!(parsed.frames.len(), 1);
        assert_eq!(parsed.frames[0].reliability, 3);
        assert_eq!(parsed.frames[0].body, body);
        assert!(parse_frame_set(&[0xc0, 0, 0, 0]).is_err()); // ACK, not a frame set
    }

    #[test]
    fn java_status_description_accepts_both_shapes() {
        let legacy = b"\x00{\"description\":\"MegaCraft test\",\"players\":{\"online\":3}}";
        assert_eq!(parse_java_status(legacy).expect("legacy"), "MegaCraft test");
        let modern = b"\x00{\"description\":{\"text\":\"\",\"extra\":[{\"text\":\"Mega\"},{\"text\":\"Craft\"}]}}";
        assert_eq!(parse_java_status(modern).expect("modern"), "MegaCraft");
        assert!(parse_java_status(b"\x01{}").is_err());
    }

    #[test]
    fn java_login_packet_layout_uses_login_state() {
        let handshake = java_handshake("example.com", 25565, JAVA_PROTOCOL_1_12_2, 2);
        assert_eq!(handshake.last().copied(), Some(2));
        let start = java_login_start("Steve");
        assert_eq!(start[1], 0x00);
        assert_eq!(&start[3..], b"Steve");
    }

    #[test]
    fn java_login_success_and_disconnect_parse_chat_json() {
        let mut success = vec![0x02];
        success.extend_from_slice(br#"{"uuid":"1111-2222","name":"Tester"}"#);
        assert_eq!(
            parse_java_login_success(&success).expect("success"),
            JavaLogin { username: "Tester".to_owned(), uuid: "1111-2222".to_owned() }
        );
        let mut disconnect = vec![0x00];
        disconnect.extend_from_slice(br#"{"text":"Server is full"}"#);
        assert_eq!(parse_java_disconnect(&disconnect).expect("disconnect"), "Server is full");
        assert!(parse_java_login_success(&disconnect).is_err());
    }

    #[test]
    fn java_login_reaches_join_game_without_encryption() {
        let listener = TcpListener::bind("127.0.0.1:0").expect("bind");
        let port = listener.local_addr().expect("addr").port();
        let server = thread::spawn(move || {
            let (mut stream, _) = listener.accept().expect("accept");
            stream.set_read_timeout(Some(Duration::from_secs(2))).ok();
            let handshake = read_java_packet(&mut stream).expect("handshake");
            assert_eq!(handshake.first().copied(), Some(0x00));
            assert_eq!(handshake.last().copied(), Some(2));
            let login = read_java_packet(&mut stream).expect("login start");
            assert_eq!(&login[2..], b"Steve");
            let mut success = vec![0x02];
            success.extend_from_slice(br#"{"uuid":"abc","name":"Steve"}"#);
            stream.write_all(&java_packet(&success)).expect("success write");
            // Join Game: entity id 42, survival, overworld, normal, 20 slots, "flat".
            let join = [
                0x23, 0, 0, 0, 42, 0, 0, 0, 0, 0, 2, 20, 4, b'f', b'l', b'a', b't',
            ];
            stream.write_all(&java_packet(&join)).expect("join write");
        });
        let mut session = parse_address(&format!("127.0.0.1:{port}")).expect("session");
        session.java = true;
        session.protocol = JAVA_PROTOCOL_1_12_2;
        let login = java_login(&session).expect("login");
        assert_eq!(login.username, "Steve");
        assert_eq!(login.uuid, "abc");
        server.join().expect("server thread");
    }

    #[test]
    fn java_encryption_request_fails_clearly() {
        let listener = TcpListener::bind("127.0.0.1:0").expect("bind");
        let port = listener.local_addr().expect("addr").port();
        let server = thread::spawn(move || {
            let (mut stream, _) = listener.accept().expect("accept");
            stream.set_read_timeout(Some(Duration::from_secs(2))).ok();
            let _ = read_java_packet(&mut stream).expect("handshake");
            let _ = read_java_packet(&mut stream).expect("login start");
            stream.write_all(&java_packet(&[0x01])).expect("encryption write");
        });
        let mut session = parse_address(&format!("127.0.0.1:{port}")).expect("session");
        session.java = true;
        session.protocol = JAVA_PROTOCOL_1_12_2;
        let error = java_login(&session).expect_err("encryption must fail");
        assert!(error.contains("encryption"), "{error}");
        server.join().expect("server thread");
    }

    #[test]
    fn bedrock_reply2_ack_and_login_packet_layout() {
        let reply = open_connection_reply_2(42, 7, 1400);
        assert_eq!(reply[0], 0x08);
        assert_eq!(
            parse_open_connection_reply_2(&reply).expect("reply 2"),
            OpenConnectionReply2 { server_guid: 42, cookie: 7, mtu: 1400 }
        );
        assert!(parse_open_connection_reply_2(&reply[..28]).is_err());

        let ack = encode_ack(258);
        assert_eq!(ack, vec![0xc0, 1, 2, 1, 0]);
        assert_eq!(parse_ack(&ack).expect("ack"), vec![258]);

        let accepted = connection_request_accepted(
            &IpAddr::V4(std::net::Ipv4Addr::new(127, 0, 0, 1)),
            19132,
            5,
            6,
        );
        assert_eq!(parse_connection_request_accepted(&accepted).expect("accepted"), (5, 6));

        let (chain, client) = bedrock_offline_login_fixtures(
            "Steve",
            "127.0.0.1:19132",
            99,
        );
        let login = bedrock_login_packet(113, &chain, &client);
        assert_eq!(&login[..6], &[0x01, 113, 0, 0, 0, 0]);
        let (payload_len, payload_used) = decode_varint(&login[6..]).expect("payload length");
        assert_eq!(6 + payload_used + payload_len as usize, login.len());
        let body_start = 6 + payload_used;
        let (chain_len, chain_used) = decode_varint(&login[body_start..]).expect("chain length");
        let chain_start = body_start + chain_used;
        assert_eq!(&login[chain_start..chain_start + chain_len as usize], chain.as_bytes());
        let (client_len, client_used) =
            decode_varint(&login[chain_start + chain_len as usize..]).expect("client length");
        let client_start = chain_start + chain_len as usize + client_used;
        assert_eq!(&login[client_start..client_start + client_len as usize], client.as_bytes());
        assert!(crate::json::parse(&chain).is_ok());
        assert!(crate::json::parse(&client).is_ok());
        assert_eq!(parse_bedrock_play_status(&[0x02, 0, 0, 0, 0]).expect("status"), 0);
        assert_eq!(
            parse_bedrock_play_status(&[0x02, 0, 0, 0, 1]).expect("status").to_string(),
            "1"
        );
    }

    #[test]
    fn bedrock_login_handshake_reaches_play_status() {
        let server = UdpSocket::bind("127.0.0.1:0").expect("bind");
        server.set_read_timeout(Some(Duration::from_secs(2))).ok();
        let port = server.local_addr().expect("addr").port();
        let server_id = "MCPE;Bedrock test;137;1.1.5";
        let peer = thread::spawn(move || {
            let mut buffer = [0u8; 4096];
            let (read, client) = server.recv_from(&mut buffer).expect("ping");
            assert_eq!(buffer[0], 0x01);
            let mut pong = vec![0x1cu8];
            pong.extend_from_slice(&0x1122u64.to_be_bytes());
            pong.extend_from_slice(&42u64.to_be_bytes());
            pong.extend_from_slice(&RAKNET_MAGIC);
            pong.extend_from_slice(&(server_id.len() as u16).to_be_bytes());
            pong.extend_from_slice(server_id.as_bytes());
            assert_eq!(read, 33);
            server.send_to(&pong, client).expect("pong");

            let (read, _) = server.recv_from(&mut buffer).expect("request 1");
            assert_eq!(buffer[0], 0x05);
            assert_eq!(read, 1400);
            server.send_to(&open_connection_reply_1(42, None, 1400), client).expect("reply 1");

            let (_, _) = server.recv_from(&mut buffer).expect("request 2");
            assert_eq!(buffer[0], 0x07);
            assert_eq!(&buffer[1..17], &RAKNET_MAGIC);
            server.send_to(&open_connection_reply_2(42, 0x1234, 1400), client).expect("reply 2");

            let (read, _) = server.recv_from(&mut buffer).expect("ack reply 2");
            assert_eq!(parse_ack(&buffer[..read]).expect("ack"), vec![0]);

            let (read, _) = server.recv_from(&mut buffer).expect("connection request");
            let frames = parse_frame_set(&buffer[..read]).expect("request frame");
            assert_eq!(frames.sequence, 0);
            let request = &frames.frames[0].body;
            assert_eq!(request[0], 0x09);
            let request_time = u64::from_be_bytes(request[1..9].try_into().expect("time"));
            let accepted = connection_request_accepted(
                &client.ip(),
                client.port(),
                request_time,
                request_time + 1,
            );
            server.send_to(&frame_set(0, &accepted, 3), client).expect("accepted");

            let (read, _) = server.recv_from(&mut buffer).expect("ack accepted");
            assert_eq!(parse_ack(&buffer[..read]).expect("ack"), vec![0]);

            let (read, _) = server.recv_from(&mut buffer).expect("new incoming");
            let frames = parse_frame_set(&buffer[..read]).expect("incoming frame");
            assert_eq!(frames.frames[0].body[0], 0x13);
            server.send_to(&encode_ack(1), client).expect("ack incoming");

            let (read, _) = server.recv_from(&mut buffer).expect("login batch");
            let frames = parse_frame_set(&buffer[..read]).expect("login frame");
            assert_eq!(frames.sequence, 2);
            let packets = parse_bedrock_batch(&frames.frames[0].body).expect("login packets");
            assert_eq!(packets.len(), 1);
            assert_eq!(packets[0][0], 0x01);
            assert_eq!(&packets[0][1..5], &113u32.to_le_bytes());
            let status = bedrock_batch(&[vec![0x02, 0, 0, 0, 0]]);
            server.send_to(&frame_set(3, &status, 3), client).expect("play status");
        });
        let session = parse_address(&format!("127.0.0.1:{port}")).expect("session");
        assert_eq!(probe_bedrock(&session).expect("bedrock login"), server_id);
        peer.join().expect("bedrock peer");
    }

    #[test]
    fn play_codecs_decode_join_chat_and_player_list() {
        let join = [
            0x23, 0, 0, 0, 42, 1, 0, 0, 0, 0, 2, 20, 4, b'f', b'l', b'a', b't',
        ];
        let decoded = parse_java_join_game(&join, JAVA_PROTOCOL_1_12_2).expect("join");
        assert_eq!(decoded.entity_id, 42);
        assert_eq!(decoded.gamemode, 1);
        assert_eq!(decoded.level_type, "flat");

        let mut chat = vec![0x0f];
        chat.extend_from_slice(&encode_java_string("{\"text\":\"<Bob> hi\"}"));
        chat.push(0);
        assert_eq!(parse_java_chat(&chat, JAVA_PROTOCOL_1_12_2).expect("chat"), "<Bob> hi");

        let mut list = vec![0x2e];
        list.extend_from_slice(&encode_varint(0)); // add player
        list.extend_from_slice(&encode_varint(1));
        list.extend_from_slice(&[3u8; 16]); // UUID
        list.extend_from_slice(&encode_java_string("Bob"));
        list.extend_from_slice(&encode_varint(0)); // properties
        list.extend_from_slice(&encode_varint(0)); // gamemode
        list.extend_from_slice(&encode_varint(20)); // ping
        list.push(0); // no display name
        assert_eq!(
            parse_java_player_list(&list, JAVA_PROTOCOL_1_12_2).expect("list"),
            PlayerListDelta { joined: vec!["Bob".to_owned()], left: Vec::new() }
        );

        let start = [0x0b, 14, 18, 0, 0, 0]; // unique=7, runtime=9 (zigzag)
        assert_eq!(parse_bedrock_start_game(&start).expect("start game"), 9);
        let legacy = [0x03, 14, 0, 0, 0, 0]; // unique=7 zigzag
        assert_eq!(parse_bedrock_legacy_start_game(&legacy).expect("legacy start"), 7);
        let text = bedrock_text_packet("Bob", "hi");
        assert_eq!(parse_bedrock_text(&text).expect("text"), ("Bob".to_owned(), "hi".to_owned()));

        assert_eq!(parse_bedrock_set_time(&test_bedrock_set_time(6000)).expect("time"), (true, 6000));
        assert_eq!(parse_bedrock_remove_entity(&test_bedrock_remove_entity(77)).expect("remove"), 77);
        let block = parse_bedrock_update_block(&test_bedrock_update_block(1, 64, 2, 3, 1))
            .expect("update")
            .expect("block change");
        assert_eq!(block.state, crate::save::state_from_parts(3, 1));
        let moved = parse_bedrock_move_player(&test_bedrock_move_player(9, 1.0, 64.0, 2.0))
            .expect("move player")
            .expect("move");
        assert_eq!(moved.id, 9);
        let ent = parse_bedrock_move_entity(&test_bedrock_move_entity(9, 2.0, 65.0, 3.0))
            .expect("move entity")
            .expect("entity");
        assert_eq!(ent.id, 9);
        let add = parse_bedrock_add_entity(&test_bedrock_add_entity(55, 32, 3.0, 64.0, 4.0))
            .expect("add entity")
            .expect("spawn");
        assert_eq!(add.id, 55);
        let list = parse_bedrock_player_list(&test_bedrock_player_list_add("Bob", 7)).expect("list");
        assert_eq!(list.joined.len(), 1);
        assert_eq!(list.joined[0].name, "Bob");
        let chunk = parse_bedrock_full_chunk(&test_bedrock_full_chunk(2, -1, 1))
            .expect("chunk")
            .expect("decoded");
        assert_eq!(chunk.chunk.x, 2);
        assert_eq!(chunk.chunk.z, -1);
        assert_eq!(chunk.chunk.get_block(0, 0, 0), crate::save::state_from_parts(1, 0));
    }

    #[test]
    fn live_java_session_bridges_chat_and_join_state() {
        let _guard = NETWORK_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        let listener = TcpListener::bind("127.0.0.1:0").expect("bind");
        let port = listener.local_addr().expect("addr").port();
        let server = thread::spawn(move || {
            let (mut stream, _) = listener.accept().expect("accept");
            stream.set_read_timeout(Some(Duration::from_secs(2))).ok();
            let _ = read_java_packet(&mut stream).expect("handshake");
            let _ = read_java_packet(&mut stream).expect("login start");
            let mut success = vec![0x02];
            success.extend_from_slice(br#"{"uuid":"abc","name":"Steve"}"#);
            stream.write_all(&java_packet(&success)).expect("success");
            let join = [
                0x23, 0, 0, 0, 42, 0, 0, 0, 0, 0, 2, 20, 4, b'f', b'l', b'a', b't',
            ];
            stream.write_all(&java_packet(&join)).expect("join");
            let outbound = read_java_packet(&mut stream).expect("outbound chat");
            assert_eq!(outbound[0], 0x01);
            assert_eq!(&outbound[2..], b"hello");
            let mut chat = vec![0x0f];
            chat.extend_from_slice(&encode_java_string("{\"text\":\"<Bob> hi\"}"));
            chat.push(0);
            stream.write_all(&java_packet(&chat)).expect("inbound chat");
            thread::sleep(Duration::from_millis(300));
        });

        let mut session = parse_address(&format!("127.0.0.1:{port}")).expect("session");
        session.java = true;
        session.protocol = JAVA_PROTOCOL_1_12_2;
        start_session(&session);
        assert!(session_info().expect("connecting").phase == SessionPhase::Connecting);
        let mut events = Vec::new();
        for _ in 0..80 {
            events.extend(drain_events());
            if send_chat("hello") {
                break;
            }
            thread::sleep(Duration::from_millis(10));
        }
        for _ in 0..80 {
            events.extend(drain_events());
            if events.iter().any(|event| matches!(event, PlayEvent::Chat { .. })) {
                break;
            }
            thread::sleep(Duration::from_millis(10));
        }
        events.extend(drain_events());
        clear_session();
        server.join().expect("server thread");
        assert!(events.iter().any(|event| matches!(event, PlayEvent::Status(info) if info.phase == SessionPhase::Online)));
        assert!(events.iter().any(|event| matches!(event, PlayEvent::LocalPlayer { entity_id: 42 })));
        assert!(events.iter().any(|event| matches!(event, PlayEvent::Chat { message, .. } if message == "<Bob> hi")));
    }

    #[test]
    fn live_java_session_syncs_chunks_entities_and_movement() {
        let _guard = NETWORK_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        let listener = TcpListener::bind("127.0.0.1:0").expect("bind");
        let port = listener.local_addr().expect("addr").port();
        let server = thread::spawn(move || {
            let (mut stream, _) = listener.accept().expect("accept");
            stream.set_read_timeout(Some(Duration::from_secs(3))).ok();
            let _ = read_java_packet(&mut stream).expect("handshake");
            let _ = read_java_packet(&mut stream).expect("login start");
            let mut success = vec![0x02];
            success.extend_from_slice(br#"{"uuid":"abc","name":"Steve"}"#);
            stream.write_all(&java_packet(&success)).expect("success");
            let join = [
                0x23, 0, 0, 0, 42, 1, 0, 0, 0, 0, 2, 20, 4, b'f', b'l', b'a', b't',
            ];
            stream.write_all(&java_packet(&join)).expect("join");
            stream
                .write_all(&java_packet(&crate::java_protocol::test_chunk_packet(4, &[0, 0x11, 0x20], 0)))
                .expect("chunk");

            let mut keep_alive = vec![0x1f];
            keep_alive.extend_from_slice(&77i64.to_be_bytes());
            stream.write_all(&java_packet(&keep_alive)).expect("keep alive");

            let mut position = vec![0x2f];
            position.extend_from_slice(&10.0f64.to_be_bytes());
            position.extend_from_slice(&64.0f64.to_be_bytes());
            position.extend_from_slice(&(-2.0f64).to_be_bytes());
            position.extend_from_slice(&180.0f32.to_be_bytes());
            position.extend_from_slice(&0.0f32.to_be_bytes());
            position.push(0); // absolute
            position.extend_from_slice(&encode_varint(3));
            stream.write_all(&java_packet(&position)).expect("position");

            let mut spawn = vec![0x05];
            spawn.extend_from_slice(&encode_varint(99));
            spawn.extend_from_slice(&[1u8; 16]);
            spawn.extend_from_slice(&12.0f64.to_be_bytes());
            spawn.extend_from_slice(&65.0f64.to_be_bytes());
            spawn.extend_from_slice(&8.0f64.to_be_bytes());
            spawn.push(128);
            spawn.push(128);
            stream.write_all(&java_packet(&spawn)).expect("spawn player");

            let mut object = vec![0x00];
            object.extend_from_slice(&encode_varint(100));
            object.extend_from_slice(&[2u8; 16]);
            object.push(70); // item frame/object registry type
            object.extend_from_slice(&20.0f64.to_be_bytes());
            object.extend_from_slice(&66.0f64.to_be_bytes());
            object.extend_from_slice(&9.0f64.to_be_bytes());
            object.push(0);
            object.push(0);
            object.extend_from_slice(&0i32.to_be_bytes());
            stream.write_all(&java_packet(&object)).expect("spawn object");

            let mut time = vec![0x47];
            time.extend_from_slice(&1000i64.to_be_bytes());
            time.extend_from_slice(&6000i64.to_be_bytes());
            stream.write_all(&java_packet(&time)).expect("time");

            // Outbound movement can be queued before the worker sees the
            // inbound keep-alive and teleport, so identify packets by ID.
            let mut replies = Vec::new();
            for _ in 0..3 {
                replies.push(read_java_packet(&mut stream).expect("client reply"));
            }
            let reply = replies.iter().find(|packet| packet.first() == Some(&0x0b)).expect("keep alive reply");
            assert_eq!(&reply[1..], &77i64.to_be_bytes());
            let confirm = replies.iter().find(|packet| packet.first() == Some(&0x00)).expect("teleport confirm");
            assert_eq!(&confirm[1..], &encode_varint(3));
            assert!(replies.iter().any(|packet| packet.first() == Some(&0x0e)), "movement");
            thread::sleep(Duration::from_millis(100));
        });

        let mut session = parse_address(&format!("127.0.0.1:{port}")).expect("session");
        session.java = true;
        session.protocol = JAVA_PROTOCOL_1_12_2;
        start_session(&session);
        let mut events = Vec::new();
        for _ in 0..120 {
            events.extend(drain_events());
            if events.iter().any(|event| matches!(event, PlayEvent::Chunk { .. })) {
                break;
            }
            thread::sleep(Duration::from_millis(10));
        }
        assert!(send_player_position(10.0, 65.62, -2.0, 0.0, 0.0, true));
        for _ in 0..120 {
            events.extend(drain_events());
            if events.iter().any(|event| matches!(event, PlayEvent::TimeUpdate { .. })) {
                break;
            }
            thread::sleep(Duration::from_millis(10));
        }
        events.extend(drain_events());
        assert!(remote_chunk(3, -4).is_some(), "server chunk should be stored");
        assert_eq!(remote_chunk(3, -4).expect("chunk").get_block(0, 0, 0), 0x11);
        assert_eq!(local_position().map(|p| (p.0, p.1, p.2)), Some((10.0, 64.0, -2.0)));
        assert!(events.iter().any(|event| matches!(event, PlayEvent::Chunk { x: 3, z: -4 })));
        assert!(events.iter().any(|event| matches!(event, PlayEvent::PlayerPosition { teleport_id: 3, .. })));
        assert!(events.iter().any(|event| matches!(event, PlayEvent::EntitySpawn { id: 99, .. })));
        assert!(events.iter().any(|event| matches!(event, PlayEvent::EntitySpawn { id: 100, .. })));
        assert!(events.iter().any(|event| matches!(event, PlayEvent::TimeUpdate { time_of_day: 6000, .. })));
        // Let the worker flush queued replies before invalidating its
        // generation; otherwise it can exit before writing them.
        server.join().expect("server thread");
        clear_session();
        assert!(remote_chunk(3, -4).is_none());
    }

    #[test]
    fn bedrock_live_session_syncs_protocol113_packets() {
        let _guard = NETWORK_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        let server = UdpSocket::bind("127.0.0.1:0").expect("bind");
        server.set_read_timeout(Some(Duration::from_secs(2))).ok();
        let port = server.local_addr().expect("addr").port();
        let server_id = "MCPE;Bedrock play;137;1.1.5";
        let peer = thread::spawn(move || {
            let mut buffer = [0u8; 8192];
            let (read, client) = server.recv_from(&mut buffer).expect("ping");
            assert_eq!(buffer[0], 0x01);
            let mut pong = vec![0x1cu8];
            pong.extend_from_slice(&0x1122u64.to_be_bytes());
            pong.extend_from_slice(&42u64.to_be_bytes());
            pong.extend_from_slice(&RAKNET_MAGIC);
            pong.extend_from_slice(&(server_id.len() as u16).to_be_bytes());
            pong.extend_from_slice(server_id.as_bytes());
            assert_eq!(read, 33);
            server.send_to(&pong, client).expect("pong");

            let (_, _) = server.recv_from(&mut buffer).expect("request 1");
            server.send_to(&open_connection_reply_1(42, None, 1400), client).expect("reply 1");
            let (_, _) = server.recv_from(&mut buffer).expect("request 2");
            server.send_to(&open_connection_reply_2(42, 0x1234, 1400), client).expect("reply 2");
            let (read, _) = server.recv_from(&mut buffer).expect("ack reply 2");
            assert_eq!(parse_ack(&buffer[..read]).expect("ack"), vec![0]);

            let (read, _) = server.recv_from(&mut buffer).expect("connection request");
            let frames = parse_frame_set(&buffer[..read]).expect("request frame");
            let request = &frames.frames[0].body;
            let request_time = u64::from_be_bytes(request[1..9].try_into().expect("time"));
            let accepted = connection_request_accepted(&client.ip(), client.port(), request_time, request_time + 1);
            server.send_to(&frame_set(0, &accepted, 3), client).expect("accepted");
            let (read, _) = server.recv_from(&mut buffer).expect("ack accepted");
            assert_eq!(parse_ack(&buffer[..read]).expect("ack"), vec![0]);

            let (_, _) = server.recv_from(&mut buffer).expect("new incoming");
            server.send_to(&encode_ack(1), client).expect("ack incoming");

            let (read, _) = server.recv_from(&mut buffer).expect("login batch");
            let frames = parse_frame_set(&buffer[..read]).expect("login frame");
            let packets = parse_bedrock_batch(&frames.frames[0].body).expect("login packets");
            assert_eq!(packets[0][0], 0x01);

            let play_status = bedrock_batch_zlib(&[vec![0x02, 0, 0, 0, 0]]);
            server.send_to(&frame_set(3, &play_status, 3), client).expect("play status");
            let start = test_bedrock_start_game(9);
            let chunk = test_bedrock_full_chunk(1, 2, 1);
            let add = test_bedrock_add_entity(55, 32, 3.0, 64.0, 4.0);
            let move_e = test_bedrock_move_entity(55, 4.0, 64.0, 5.0);
            let move_p = test_bedrock_move_player(9, 10.0, 64.0, -2.0);
            let time = test_bedrock_set_time(6000);
            let list = test_bedrock_player_list_add("Bob", 7);
            let batch = bedrock_batch_zlib(&[start, chunk, add, move_e, move_p, time, list]);
            server.send_to(&frame_set(4, &batch, 3), client).expect("play batch");

            // allow client to process
            let _ = server.recv_from(&mut buffer);
        });

        let session = parse_address(&format!("127.0.0.1:{port}")).expect("session");
        start_session(&session);
        let mut events = Vec::new();
        for _ in 0..120 {
            events.extend(drain_events());
            if events.iter().any(|event| matches!(event, PlayEvent::TimeUpdate { .. }))
                && remote_chunk(1, 2).is_some()
            {
                break;
            }
            thread::sleep(Duration::from_millis(10));
        }
        events.extend(drain_events());
        clear_session();
        peer.join().expect("peer");
        assert!(events.iter().any(|event| matches!(event, PlayEvent::Status(info) if info.phase == SessionPhase::Online)));
        assert!(events.iter().any(|event| matches!(event, PlayEvent::LocalPlayer { entity_id: 9 })));
        assert!(events.iter().any(|event| matches!(event, PlayEvent::Chunk { x: 1, z: 2 })));
        assert!(events.iter().any(|event| matches!(event, PlayEvent::EntitySpawn { id: 55, .. })));
        assert!(events.iter().any(|event| matches!(event, PlayEvent::EntityMove { id: 55, .. })));
        assert!(events.iter().any(|event| matches!(event, PlayEvent::PlayerPosition { .. })));
        assert!(events.iter().any(|event| matches!(event, PlayEvent::TimeUpdate { time_of_day: 6000, .. })));
        assert!(events.iter().any(|event| matches!(event, PlayEvent::PlayerJoin { name, .. } if name == "Bob")));
    }
}













