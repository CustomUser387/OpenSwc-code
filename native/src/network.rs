//! Wire codecs for the two transports identified in the original binary:
//! Bedrock/RakNet (UDP 19132) and the Java Edition bridge (TCP 25565).
//!
//! The original strings mention `RakNet`, `LAN RakNet magic`, `MCPE`,
//! `createProtocol015Login`, `Java18817LegacyJavaPackets`, `Java340 chunk packet
//! length` and `Unsupported Java protocol`. These codecs are the first step of
//! P3 in `docs/ENGINE_PLAN.md`: they are pure functions, so they are tested on
//! the host before any Android socket is opened.

use std::fmt;
use std::net::{ToSocketAddrs, UdpSocket};
use std::sync::Mutex;
use std::time::{Duration, SystemTime, UNIX_EPOCH};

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
    Ok(NetworkSession {
        host: host.to_owned(),
        port,
        java,
        protocol: if java { JAVA_PROTOCOL_1_12_2 } else { 0 },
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
}
