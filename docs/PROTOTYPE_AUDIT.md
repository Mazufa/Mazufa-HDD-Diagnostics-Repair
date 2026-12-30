# Prototype audit
Four distinct prototypes are now available; an additional upload is a byte-identical copy of the v3 GUI.
- Legacy diagnostics: retain read-only access design, 64-bit offsets, latency, worst-status aggregation, CSV, SMART snapshots and Windows event/reliability collection. Do not reuse synchronous UI loop, implicit physical/virtual mapping, fixed block assumptions or report placement without validation.
- Preflight: retain Storage inventory and SMART discovery concept; remove fixed device paths and private identifiers.
- v3 GUI: retain tabs, JSON parsing, periodic refresh and report concept; replace synchronous queries and hardcoded identities.
- P1 initial modules provide pure SMART parsing and read-only inventory. Identity matching is a helper, not authorization to scan. No raw device reader or repair operation is enabled.
- Synthetic assertions supplied; Windows PowerShell execution pending. No production disks tested. Independent backup restoration remains unverified.

## v2 audit
The v2 prototype adds configurable block size and latency threshold, controller inventory, 30-day event logs, SMART JSON snapshots, capabilities and self-test logs, optional read-only filesystem check, extended self-test, CSV and PNG reporting. Retain these concepts. Do not execute the legacy script unchanged: physical/virtual identity is ambiguous, report destination is not verified, synchronous reads block UI, temperature is not monitored during scanning, and a partially tested map cell can appear green. Explicitly distinguish partial coverage, short reads and native errors. Gate intensive tests on verified backup, identity and thermal policy. No real-device tests performed.
