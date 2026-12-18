# DEPLOY

This repository is a **source library**, not a running service. There is
nothing to deploy, no daemon, no public port, and no production host for
the bridge itself.

## How it ships

- Consumers (bob's game host app / BQt-family apps) compile the headers and
  `src/OmniWebSocket.cpp` into their own build.
- `OmniBobGameProtocol.h` and `OmniBobGameSession.h` are header-only and
  Qt-free — drop-in with a C++17 compiler.
- `OmniBobGameClient.h` + `OmniWebSocket.*` need Qt WebSocket; they are built
  with the host app.

## Local verification (this checkout)

```
./build.ps1
./build/test_omni_bobgame_protocol.exe
./build/test_omni_bobgame_session.exe
./build/smoke_room.exe          # live network to wss://ws.bobsgame.com
```

Toolchain used for the recorded verification: g++ 15.2.0 (w64devkit), C++17.

## Runtime endpoints referenced by tests

- `wss://ws.bobsgame.com` — live-room smoke only (`tests/smoke_omni_bobgame_room.cpp`).
  No credentials are stored in this repo; the smoke test sets a fixed display
  name and creates a throwaway room.
