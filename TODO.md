# TODO

Immediate tasks and bug fixes for bobsgame-native-bridge.
Checked into the repo per builder-prompt gap extraction (2026-12-18).

## Open

- [ ] **Qt presence check for the client/smoke lane.** `OmniBobGameClient.h` +
      `OmniWebSocket.h`/`src/OmniWebSocket.cpp` need Qt (WebSocket module).
      `tests/smoke_omni_bobgame_room.cpp` does *not* (it drives SChannel
      directly). Decide: install Qt for the client lane, or document the
      client as "built with the host app" and close the item.
- [ ] **Live-room smoke run.** `smoke_omni_bobgame_room.exe` is compiled
      (see `build.ps1`) but has not been run against `wss://ws.bobsgame.com`
      on this checkout. Needs network. Record pass/fail here after a run.
- [ ] **No reconnect/retry/backoff in the session or client layer.** A dropped
      transport currently ends the session (`Closed`) with no resume. The
      Engine.IO `sid` is parsed but never used for session resume. Decide
      whether the host app owns reconnect (keep this bridge a protocol
      client) or whether the bridge should offer a reconnect helper.
- [ ] **Client layer has no unit tests.** `OmniBobGameClient` is thin glue over
      `OmniBobGameSession` + `OmniWebSocket`; the session and protocol layers
      are fully tested (55 + 34). Qt-free testing of the client would need a
      transport mock.

## Done

- [x] Unit tests build and pass on this checkout (2026-12-16, re-verified
      2026-12-18): protocol 34/34, session 55/55 (g++ 15.2.0 / w64devkit).
- [x] Stale BQt include paths fixed in test headers (`-I../omnicore/include`
      -> `-Iinclude`). `build.ps1` added.
- [x] README corrected: smoke test is Windows/SChannel and needs no Qt; only
      the Qt transport does.
