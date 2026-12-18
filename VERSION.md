# VERSION

Single source of truth for the project version string.
Never hardcode a version in application logic — read it from here.

version: 0.1.0
date: 2026-12-16
status: alpha

Notes:
- 0.1.0 is the initial byte-identical extraction from BQt main @ `5c6e0cca`
  (v1.2.61-64 work), 2026-12-16.
- Next bump lands when a substantive behavior change ships (reconnect
  policy, client-lane build, or a protocol contract change) — not for docs.
