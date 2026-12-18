# ROADMAP

Longer-horizon milestones for bobsgame-native-bridge.
Near-term work lives in [TODO.md](TODO.md).

## Tier 1 — Core (near-term)

- **Green self-contained lane.** Keep protocol + session tests passing on
  every change (`./build.ps1` then run the two exes). This is the contract
  that makes the extraction trustworthy.
- **Live-room smoke as a real gate.** Run `smoke_omni_bobgame_room` against
  `wss://ws.bobsgame.com` when network allows; record the result. This is the
  only in-repo exercise of the wire format against the real server.

## Tier 2 — Active supporting

- **Client-lane build story.** `OmniBobGameClient` + `OmniWebSocket` build
  with the host app (Qt WebSocket). Either bring Qt into this repo's CI /
  build script, or make the "built with the host app" boundary explicit and
  tested from the host side.
- **Protocol contract pinning.** The session header names
  `bobsgameweb/src/shared/NativeBridgeProtocol.ts` as the contract. Track
  upstream drift (event names, payload shapes) and add a version/compat
  note when the contract moves.

## Tier 3 — Long-horizon (never starve)

- **Reconnect / session resume.** Engine.IO `sid` is parsed but unused for
  resume. A reconnect helper (or an explicit "host owns reconnect" policy)
  is the difference between a demo client and a production one.
- **Transport abstraction.** `OmniWebSocket` is Qt-only. A header-only
  transport interface would let the client ride other WebSocket stacks
  without touching the protocol/session layers (which are already Qt-free).
- **Non-Windows smoke.** The smoke test is Windows/SChannel by design (it was
  extracted that way). A portable TLS path would widen CI options.

## Out of scope

This repo is the **protocol bridge**, not bob's game itself and not the
toolkit. UI parity, dashboards, and white-label work belong to the consuming
apps (`bg-bobsgameweb`, BQt), not here.
