# build.ps1 — compile the self-contained tests + live-room smoke (no Qt).
# Qt client (OmniBobGameClient.h / OmniWebSocket) is built with the host app.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root
New-Item -ItemType Directory -Force -Path build | Out-Null

g++ -std=c++17 -Iinclude -o build/test_omni_bobgame_protocol tests/test_omni_bobgame_protocol.cpp
if ($LASTEXITCODE -ne 0) { throw "protocol compile failed" }

g++ -std=c++17 -Iinclude -o build/test_omni_bobgame_session tests/test_omni_bobgame_session.cpp
if ($LASTEXITCODE -ne 0) { throw "session compile failed" }

g++ -std=c++17 -Wall -Wextra -Iinclude -o build/smoke_room tests/smoke_omni_bobgame_room.cpp -lws2_32 -lsecur32
if ($LASTEXITCODE -ne 0) { throw "smoke compile failed" }

Write-Host "build ok: protocol, session, smoke_room"
