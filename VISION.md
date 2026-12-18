# VISION

What bobsgame-native-bridge is for, and the invariants that keep it honest.

**Purpose.** A native C++ client bridge to bob's game online rooms: speak
Engine.IO v4 / Socket.IO v5 over WebSocket to `wss://ws.bobsgame.com`, with
the framing and session logic extractable and testable without Qt.

**Invariants.**

1. **Protocol and session layers stay Qt-free and header-only.** They are the
   product; the Qt WebSocket transport is a replaceable edge.
2. **Byte-faithful to the contract** `bobsgameweb/src/shared/NativeBridgeProtocol.ts`.
   This repo is a protocol client, not a new transport and not a new server.
3. **Tests are the trust story.** Protocol + session suites must stay green
   (34 + 55 checks) on every change; the live-room smoke is the wire-level
   check against the real server.
4. **This repo does not grow a UI.** Parity, dashboards, and white-label work
   belong to the consuming apps.

Origin and contents: see [README.md](README.md). Near-term work:
[TODO.md](TODO.md). Longer horizon: [ROADMAP.md](ROADMAP.md).
