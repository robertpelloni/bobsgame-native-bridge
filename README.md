# bobsgame-native-bridge

Native C++ client bridge for bob's game online rooms: an Engine.IO v4 /
Socket.IO v5 packet codec, a session layer (handshake + lobby
commands), and a client over WebSocket, with a live-room smoke test.

## Origin

Split out of BQt (`robertpelloni/bqt`) on 2026-12-16 under Robert's
split-by-idea direction. This code was BQt's v1.2.61–v1.2.64 work
(2026-12-13) — the only post-freeze feature development in the
toolkit repos — and it was never really toolkit work: its consumer is
bob's game, so it now lives with the bob's game family. Source state
at split: BQt main @ `5c6e0cca`.

## Contents

- `include/OmniBobGameProtocol.h` — Engine.IO/Socket.IO packet codec.
  Header-only, no Qt, no third-party JSON dependency.
- `include/OmniBobGameSession.h` — session layer: engine.io handshake,
  lobby commands. Header-only.
- `include/OmniBobGameClient.h` — the client, over `OmniWebSocket`.
- `include/OmniWebSocket.h` + `src/OmniWebSocket.cpp` — the Qt-based
  WebSocket transport the client rides on (the one Qt dependency in
  the bridge; the protocol and session layers are Qt-free).
- `tests/test_omni_bobgame_protocol.cpp`,
  `tests/test_omni_bobgame_session.cpp` — unit tests (self-contained
  C++17; `./build.ps1` or the build line in each file's header comment).
- `tests/smoke_omni_bobgame_room.cpp` — live room smoke test
  (Windows/SChannel; connects to `wss://ws.bobsgame.com`).
- `build.ps1` — compiles the two unit tests and the smoke binary into
  `build/` (g++/w64devkit; no Qt required for these three).

## Docs

- [VISION.md](VISION.md) — purpose and invariants.
- [TODO.md](TODO.md) — open/next tasks.
- [ROADMAP.md](ROADMAP.md) — tiered milestones.
- [DEPLOY.md](DEPLOY.md) — how this library ships (it is not a service).
- [CHANGELOG.md](CHANGELOG.md) / [VERSION.md](VERSION.md) — release record
  and the single version string.

## Status

Alpha, extracted 2026-12-16 byte-identical from BQt (no genericity
edits were needed — the app-shaped parts *are* the product here).
Build verification on this extraction is reported in the split
record, not assumed. The protocol/session tests are self-contained
C++17; the live-room smoke test is Windows/SChannel and needs no Qt
(only `OmniWebSocket` / `OmniBobGameClient` — the Qt transport —
need Qt).

Local verification 2026-12-16 (this checkout, g++ 15.2.0 / w64devkit):
protocol 34/34, session 55/55 — matches the extraction claim.
