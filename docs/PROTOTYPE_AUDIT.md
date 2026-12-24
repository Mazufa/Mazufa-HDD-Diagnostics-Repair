# Prototype audit
Three distinct scripts were reviewed; the fourth upload was a byte-identical copy of the v3 GUI. The separately mentioned v2 script was not supplied.
- Legacy diagnostics: retain read-only access design, 64-bit offsets, latency, worst-status aggregation, CSV, SMART snapshots and Windows event/reliability collection. Do not reuse synchronous UI loop, implicit physical/virtual mapping, fixed block assumptions or report placement without validation.
- Preflight: retain Storage inventory and SMART discovery concept; remove fixed device paths and private identifiers.
- v3 GUI: retain tabs, JSON parsing, periodic refresh and report concept; replace synchronous queries and hardcoded identities.
- P1 initial modules provide pure SMART parsing and read-only inventory. Identity matching is a helper, not authorization to scan. No raw device reader or repair operation is enabled.
- Synthetic assertions supplied; Windows PowerShell execution pending. No production disks tested. Independent backup restoration remains unverified.
