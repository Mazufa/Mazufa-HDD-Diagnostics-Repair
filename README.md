# Mazufa-HDD-Diagnostics-Repair
Advanced open-source HDD diagnostics and repair software for Windows, featuring interactive sector maps, SMART analysis, sector reallocation verification, surface testing, Storage Spaces support, real-time thermal monitoring, automated safety checks and comprehensive health reports. Built with PowerShell and C#.

## Development status
Planning/prototype; not production-ready. Only initial SMART parsing and read-only inventory modules and synthetic assertions have been established. The product goal includes surface testing, dashboard and refurbishment assessment; actual physical repair is not promised and real-device write capabilities are not authorized.

## Autonomous development — start here
- [AGENTS.md](AGENTS.md) — binding repository-specific work and safety instructions.
- [Complete implementation guide](docs/IMPLEMENTATION_GUIDE.md) — P0–P6, module contracts, acceptance, test strategy, risk boundaries.
- [Project plan](docs/PROJECT_PLAN.md) — original scope and extension index.
- [BACKLOG.json](BACKLOG.json) — dependency-ordered machine-readable coding tasks; start P0-01.
- [Prototype audit](docs/PROTOTYPE_AUDIT.md) — what to reuse and what not to execute.
- [Live Diagnostics Dashboard](docs/LIVE_DIAGNOSTICS_DASHBOARD.md) — multi-job visual monitoring spec.

Repository: Mazufa/Mazufa-HDD-Diagnostics-Repair; branch feature/initial-development; draft PR #1. Not the Mazufa Local AI repository. No merge to main without explicit owner approval.

## Current safe synthetic test
From repository root, on approved Windows PowerShell 5.1 environment:
```powershell
powershell.exe -NoProfile -File .\tests\Test-Core.ps1
```
This runs fixtures only, without invoking storage devices. Check actual results; a complete GUI or raw scanner is not yet available. Future commands and test evidence will be added as implemented.

## License
GPL-3.0 (see [LICENSE](LICENSE)).
