# Mazufa HDD Diagnostics & Repair 3.0

Status: planning / prototype, not production-ready. Windows PowerShell 5.1, C# engine, WinForms, smartmontools 7.5. GPL-3.0 project.

## Requirements
- Discover physical SATA/USB disks, virtual Storage Spaces disks, pools, members, controllers, partitions and volumes. Match device identities by serial and capacity; never trust drive letter alone.
- Collect SMART attributes, error logs, self-test history, temperature, Windows reliability counters and event logs. Distinguish unsupported values from zero.
- Read-only surface testing with aligned blocks, cancellation, bounded retries, latency and error logging, progress and ETA. Stop on deteriorating health or temperature. Prioritize recovery before stress testing.
- Interactive maps for virtual disk and each physical member: gray untested, green successful read, orange slow, red failed. Zoom, range details, LBA and latency; distinguish aggregate blocks from individually tested sectors.
- Compare before/after SMART, pending and reallocated counts, and self-test outcomes. Report repair eligibility and limitations; firmware remapping is not physical repair. No automatic destructive operations. Evaluate refurbishment workflows on synthetic disk images only during development.
- Export CSV/JSON/HTML and map PNG, timestamped logs outside target. Redact serials and private paths in public reports.

## Architecture
src/GUI, Engine, SMART, StorageSpaces, SurfaceScan, SectorRepair (assessment and simulation), Reporting; tests/ and scripts/. Single launch script; modular implementation. Background workers must not block UI. 64-bit offsets and 512/4096-byte sector support.

## Backlog
1. Import and review existing prototypes. 2. Device discovery and SMART parsing. 3. Mock provider and unit tests. 4. Read-only engine and interactive map. 5. Thermal monitoring and cancellation. 6. Recovery readiness and repair assessment. 7. Report exports and integrated GUI. 8. Windows integration tests on disposable images and separate test hardware. 9. Package and document release.

## Acceptance
No writes to source disks; reject ambiguous identities; correctly identify Storage Spaces Simple as nonredundant; handle USB disconnects and unsupported SMART; verify 64-bit offsets, cancellation, temperature alarms, accurate map coverage and reproducible reports. No claim of repaired physical damage or guaranteed reliability. Actual hardware refurbishment requires verified independent backup and qualified assessment. Do not test against production storage. Feature branches and draft PRs only; no merge to main without owner approval. Report actual tests and outstanding work.

## Live Diagnostics Dashboard (owner-approved extension, 2026-12-30)
Implement the [Live Diagnostics Dashboard specification](LIVE_DIAGNOSTICS_DASHBOARD.md) as part of backlog items 3–8, starting with mock job snapshots and tests (LD-01). Follow its LD-01–LD-09 acceptance checklist. Reuse existing modules and maintain all safety gates. This documents approved scope only; implementation and Windows verification remain pending.

## Full autonomous implementation handover (2026-12-31)
- [Implementation guide](IMPLEMENTATION_GUIDE.md): complete privacy-sanitized functional specification, architecture, development phases P0–P6, safety policy and acceptance/test strategy reconciled with the original handbook.
- [Machine-readable backlog](../BACKLOG.json): dependency-ordered tasks with evidence and status fields. First task P0-01; LD-01–LD-09 integrated.
- [Agent instructions](../AGENTS.md): repository-scoped execution and testing workflow.

Read these together with the prototype audit and dashboard spec. The guide clarifies that many concurrent dashboard jobs may be displayed, while heavy I/O defaults to one job and real hardware tests require separate owner authorization. No automatic writes or repair of real devices in this development scope. This repository is separate from Mazufa Local AI and Dataholvi2. All development remains on the existing feature branch and draft PR; do not merge main.
