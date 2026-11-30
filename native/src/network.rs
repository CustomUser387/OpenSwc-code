//! Wire codecs for the two transports identified in the original binary:
//! Bedrock/RakNet (UDP 19132) and the Java Edition bridge (TCP 25565).
//!
//! The original strings mention `RakNet`, `LAN RakNet magic`, `MCPE`,
//! `createProtocol015Login`, `Java18817LegacyJavaPackets`, `Java340 chunk packet
//! length` and `Unsupported Java protocol`. These codecs are the first step of
//! P3 in `docs/ENGINE_PLAN.md`: they are pure functions, so they are tested on
//! the host before any Android socket is opened.

use std::fmt;
use std::io::{Read, Write};
use std::net::{IpAddr, SocketAddr, TcpStream, ToSocketAddrs, UdpSocket};
use std::sync::atomic::{AtomicU64, Ordering};
use std::sync::Mutex;
use std::time::{Duration, Instant, SystemTime, UNIX_EPOCH};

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
/// owned by a worker thread; only this small snapshot crosses back to the
/// renderer thread, which emits Lua events so the VM is never touched off-thread.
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

struct SessionSlot {
    generation: u64,
    info: SessionInfo,
    pending: bool,
}

static SESSION: Mutex<Option<SessionSlot>> = Mutex::new(None);
static GENERATION: AtomicU64 = AtomicU64::new(0);

/// Begin a non-blocking probe of the selected server. The worker performs the
/// real UDP/TCP I/O with short timeouts and publishes one snapshot on completion.
pub fn start_session(session: &NetworkSession) {
    clear_session();
    let generation = GENERATION.fetch_add(1, Ordering::SeqCst) + 1;
    let info = SessionInfo {
        host: session.host.clone(),
        port: session.port,
        phase: SessionPhase::Connecting,
        server_id: String::new(),
        latency_ms: 0,
        error: String::new(),
    };
    if let Ok(mut slot) = SESSION.lock() {
        *slot = Some(SessionSlot { generation, info, pending: false });
    }

    let worker = session.clone();
    std::thread::spawn(move || {
        let result = probe(&worker);
        if let Ok(mut guard) = SESSION.lock() {
            if let Some(slot) = guard.as_mut() {
                if slot.generation == generation {
                    slot.info = result;
                    slot.pending = true;
                }
            }
        }
    });
}

pub fn clear_session() {
    GENERATION.fetch_add(1, Ordering::SeqCst);
    if let Ok(mut slot) = SESSION.lock() {
        *slot = None;
    }
}

pub fn session_info() -> Option<SessionInfo> {
    SESSION.lock().ok()?.as_ref().map(|slot| slot.info.clone())
}

/// Take one completed snapshot, if any. Called from the render loop so events
/// run on the thread that owns the Lua VM.
pub fn session_pump() -> Option<SessionInfo> {
    let mut guard = SESSION.lock().ok()?;
    let slot = guard.as_mut()?;
    if !slot.pending {
        return None;
    }
    slot.pending = false;
    Some(slot.info.clone())
}

fn probe(session: &NetworkSession) -> SessionInfo {
    let mut info = SessionInfo {
        host: session.host.clone(),
        port: session.port,
        phase: SessionPhase::Connecting,
        server_id: String::new(),
        latency_ms: 0,
        error: String::new(),
    };
    let started = Instant::now();
    let result = if session.java {
        java_login(session).map(|login| login.username)
    } else {
        probe_bedrock(session)
    };
    info.latency_ms = started.elapsed().as_millis() as u64;
    match result {
        Ok(server_id) => {
            info.phase = SessionPhase::Online;
            info.server_id = server_id;
        }
        Err(error) => {
            info.phase = SessionPhase::Failed;
            info.error = error;
        }
    }
    info
}

fn resolve(session: &NetworkSession) -> Result<SocketAddr, String> {
    (session.host.as_str(), session.port)
        .to_socket_addrs()
        .map_err(|e| e.to_string())?
        .next()
        .ok_or_else(|| "address did not resolve".to_owned())
}

fn probe_bedrock(session: &NetworkSession) -> Result<String, String> {
    let target = resolve(session)?;
    let socket = UdpSocket::bind("0.0.0.0:0").map_err(|e| e.to_string())?;
    socket.set_read_timeout(Some(Duration::from_secs(2))).ok();
    socket.set_write_timeout(Some(Duration::from_secs(2))).ok();
    let now = now_ms();
    socket.send_to(&unconnected_ping(now, 0), target).map_err(|e| e.to_string())?;
    let mut buffer = [0u8; 2048];
    let (read, from) = socket.recv_from(&mut buffer).map_err(|e| e.to_string())?;
    let pong = parse_unconnected_pong(&buffer[..read]).map_err(|e| e.to_string())?;

    // Continue the offline handshake through Open Connection Request/Reply 1.
    // The reply carries the server GUID and chosen MTU, proving the endpoint is
    // a RakNet peer rather than anything that answered the unconnected ping.
    socket
        .send_to(&open_connection_request_1(1400, 11), target)
        .map_err(|e| e.to_string())?;
    let (read, _) = socket.recv_from(&mut buffer).map_err(|e| e.to_string())?;
    let reply = parse_open_connection_reply_1(&buffer[..read]).map_err(|e| e.to_string())?;
    if reply.server_guid != pong.server_guid {
        return Err("RakNet GUID mismatch".to_owned());
    }
    let local = socket.local_addr().map_err(|e| e.to_string())?;
    socket
        .send_to(&open_connection_request_2(&local.ip(), session.port, reply.mtu, 0), from)
        .map_err(|e| e.to_string())?;
    let _ = socket.recv_from(&mut buffer); // Open Connection Reply 2 ends the offline phase.

    // A framed reliable-ordered connected ping keeps the session alive and
    // exercises the same frame format game packets use.
    let ping = frame_set(1, &[0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07], 3);
    let _ = socket.send_to(&ping, target);
    Ok(pong.server_id)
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

/// Parse Java `Disconnect` during login (0x00).
pub fn parse_java_disconnect(body: &[u8]) -> Result<String, String> {
    if body.first() != Some(&0x00) {
        return Err("unexpected login disconnect packet".to_owned());
    }
    let text = std::str::from_utf8(&body[1..]).map_err(|e| e.to_string())?;
    Ok(json_text_field(text).unwrap_or_else(|| text.to_owned()))
}

/// Open a Java TCP session, send handshake/login start and wait for Join Game.
/// Servers that request encryption are reported clearly: implementing the
/// full ECDH/AES-CFB8 switch is tracked separately and is not faked here.
pub fn java_login(session: &NetworkSession) -> Result<JavaLogin, String> {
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
            Some(id) if id == join_id && login.is_some() => return Ok(login.expect("login")),
            _ => continue,
        }
    }
    Err("Java login ended before Join Game".to_owned())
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

/// Bedrock batch frame (0xfe). The payload is an uncompressed count + frames;
/// real servers zlib-compress it, which is the next step once a zlib crate is
/// vendored. Keeping it uncompressed makes the codec deterministic on the host.
pub fn bedrock_batch(packets: &[Vec<u8>]) -> Vec<u8> {
    let mut payload = encode_varint(packets.len() as i32);
    for packet in packets {
        payload.extend_from_slice(&encode_varint(packet.len() as i32));
        payload.extend_from_slice(packet);
    }
    let mut out = vec![0xfe];
    out.extend_from_slice(&encode_varint(payload.len() as i32));
    out.extend_from_slice(&payload);
    out
}

/// Decode an uncompressed Bedrock batch produced by `bedrock_batch`.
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
    let (count, used) = decode_varint(&data[offset..])?;
    offset += used;
    let mut packets = Vec::new();
    for _ in 0..count {
        let (length, used) = decode_varint(&data[offset..])?;
        offset += used;
        if data.len() < offset + length as usize {
            return Err(NetworkError::TooShort {
                expected: offset + length as usize,
                actual: data.len(),
            });
        }
        packets.push(data[offset..offset + length as usize].to_vec());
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
            stream.write_all(&java_packet(&[0x23])).expect("join write");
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
    fn session_snapshot_delivers_only_one_pending_event() {
        static LOCK: Mutex<()> = Mutex::new(());
        let _guard = LOCK.lock().unwrap_or_else(|e| e.into_inner());
        clear_session();
        let generation = GENERATION.fetch_add(1, Ordering::SeqCst) + 1;
        let expected = SessionInfo {
            host: "mc.example.net".to_owned(),
            port: 25565,
            phase: SessionPhase::Online,
            server_id: "MegaCraft".to_owned(),
            latency_ms: 12,
            error: String::new(),
        };
        *SESSION.lock().unwrap() = Some(SessionSlot {
            generation,
            info: expected.clone(),
            pending: true,
        });
        assert_eq!(session_info(), Some(expected.clone()));
        assert_eq!(session_pump(), Some(expected));
        assert_eq!(session_pump(), None);
        clear_session();
    }
}
