# Changelog

All notable changes to bobsgame-native-bridge.
Format loosely follows [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

### Added

- `build.ps1` — compiles the two unit tests and the live-room smoke binary
  into `build/` (g++/w64devkit; no Qt required for these three).
- `.gitignore` — keeps `build/` and compiled artifacts out of the tree.
- `TODO.md`, `ROADMAP.md`, `VERSION.md`, `CHANGELOG.md` — core docs from the
  2026-12-18 builder-prompt gap extraction.

### Fixed

- Stale build comments in the three test headers pointed at the old BQt
  layout (`-I../omnicore/include`). Now `-Iinclude`, matching this checkout.

### Changed

- README: smoke test documented as Windows/SChannel (no Qt); only
  `OmniWebSocket` / `OmniBobGameClient` need Qt. Local verification recorded
  (protocol 34/34, session 55/55).

## [0.1.0] - 2026-12-16

### Added

- Initial extraction from BQt main @ `5c6e0cca` (byte-identical, v1.2.61-64
  work), split-by-idea into `robertpelloni/bobsgame-native-bridge`:
  - `include/OmniBobGameProtocol.h` — Engine.IO v4 / Socket.IO v5 packet codec
    (header-only, no Qt, no third-party JSON).
  - `include/OmniBobGameSession.h` — engine.io handshake + lobby commands
    (header-only).
  - `include/OmniBobGameClient.h` — client over `OmniWebSocket`.
  - `include/OmniWebSocket.h` + `src/OmniWebSocket.cpp` — Qt WebSocket
    transport (the one Qt dependency).
  - `tests/test_omni_bobgame_protocol.cpp` (34 checks),
    `tests/test_omni_bobgame_session.cpp` (55 checks),
    `tests/smoke_omni_bobgame_room.cpp` (live-room smoke, Windows/SChannel).
- `README.md` — origin, contents, status.
