# Mazufa Live Diagnostics Dashboard

Status: approved for development by project owner, 2026-12-30. Not implemented in this repository yet.
Parent specification: [PROJECT_PLAN.md](PROJECT_PLAN.md).
Target: existing Windows PowerShell 5.1 / C# / WinForms architecture, feature/initial-development, draft PR #1.

## Background and scope

Reuse the workflow proven in the separate Dataholvi2 recovery project's PowerShell/WinForms monitoring prototype. Its dashboard displayed independent G/H SHA-256 verification jobs, byte-weighted progress, files completed, processed and total GB, average MB/s, remaining hours, estimated finish timestamp, manual refresh and automatic refresh. This is a functional UI reference, not a claim that the HDD engine or production GUI has been implemented. Do not copy private backup paths, filenames, disk serial numbers or recovery data into the repository. No prototype source is supplied by this document.

Build one reusable live diagnostics module within the existing application, not a separate replacement for the application.

## Functional requirements

- Independent cards for each physical disk, with model, capacity and stable verified device identity; identify virtual Storage Spaces volumes and physical members separately. Never identify a target solely by drive letter.
- Concurrent background diagnostic and verification jobs, subject to resource, thermal and safety limits. Display job type, current stage, independent status and last update.
- Progress bars, interactive time-series charts and existing interactive surface map integration; allow zoom and range details. Show tested bytes/sectors/blocks or verified files as appropriate and distinguish actual coverage from sampled or aggregated map cells.
- Report total, processed and remaining bytes; count completed, successful, mismatched and failed files or operations separately. For SHA-256 jobs, use weighted byte progress, not file count as the primary estimate.
- Display elapsed time, current and rolling/average throughput, remaining time estimate and estimated local completion time. Use explicit decimal MB/GB or labelled binary MiB/GiB consistently. For concurrent devices show per-job and aggregate throughput without double-counting.
- Display SMART temperature, pending/reallocated/uncorrectable sectors when supported, error counters, latency distribution and slow/failed regions. Report unsupported and stale values separately from zero. Do not mark reallocation as physical repair.
- Update automatically at a configurable interval (default 5 seconds for job snapshots), allow manual refresh and suspend UI polling without suspending work. Keep UI responsive; avoid polling a busy or failing drive aggressively.
- Clearly differentiate running, waiting, paused (if supported), completed, cancelled, failed and unknown/stale jobs. Closing the dashboard must not implicitly cancel independent background work; provide explicit safe cancellation and clearly document application shutdown behavior.
- Timestamped structured event logs and CSV/JSON/HTML exports; map PNG through existing reporting. Store outside the target disk; sanitize sensitive paths/identifiers in public exports.
- Surface any identity mismatch, temperature alarm, disconnect, I/O error or incomplete verification. Fail closed if data required for safety decisions is unavailable.

## Architecture and implementation order

1. Read existing project plan, prototype audit, SMART and StorageSpaces modules; preserve existing interfaces and reuse tested components.
2. Define immutable job snapshots and a mock provider with stable job/device IDs, state, timestamps, counters, coverage and error metadata. Use 64-bit counters/offsets and a monotonic timer for durations.
3. Implement independent background job publication and thread-safe WinForms UI updates. Use cancellation tokens/cooperative cancellation; no blocking disk operations on the UI thread.
4. Implement cards, accessible progress bars, charts and map integration. Use readable dark-theme button text, keyboard navigation and a textual status alongside colors. Keep data available when switching tabs.
5. Implement throughput and ETA calculations: compute rates from observed byte deltas over time, handle zero/stalled/unknown totals, report ETA as calculating until sufficient samples exist, and avoid falsely showing 100% success on errors. For large files, completed-file progress may be stepped; label it accordingly. No invented intra-file progress.
6. Connect only read-only diagnostics and verification adapters that already pass the project safety requirements. Integrate thermal policy, logging, export and cancellation. Repair assessment or simulation is a separate explicitly labelled stage.
7. Add automated synthetic tests and Windows UI/integration tests before marking anything complete.

## Safety boundary

Default read-only execution. Do not introduce any automatic writing, erasing, remapping or firmware changes. Actual hardware refurbishment is outside this dashboard implementation; keep the existing project safety gates and synthetic-image-only development scope. Do not run tests on production or recovery disks. Never treat dashboard progress or matching two hashes alone as proof of full backup coverage or recoverability. Do not silently resume an operation against a changed device identity.

## Acceptance criteria / autonomous coding backlog

- [ ] LD-01: mock provider and unit-tested job snapshot contract.
- [ ] LD-02: independent cards and background updates, no blocked UI.
- [ ] LD-03: byte-weighted progress, throughput, ETA and state handling tested with deterministic clock/data.
- [ ] LD-04: interactive charts, map integration, accessible dark theme and usable resize behavior.
- [ ] LD-05: supported SMART/temperature/error telemetry, stale and unsupported handling.
- [ ] LD-06: explicit cancellation, no implicit cancel on dashboard close, resource limits and failure handling.
- [ ] LD-07: structured logs/export; sensitive data redaction; safe destination.
- [ ] LD-08: regression and Windows integration tests with mock providers/disposable images only; test large counters, zero totals, stalls, partial coverage, errors, disconnects, independent concurrent jobs and cancellation.
- [ ] LD-09: user documentation with screenshots, limitations and verified test results.

Follow the parent project's feature-branch/draft-PR workflow. Do not merge main, deploy, execute on real recovery devices or incur costs without owner approval. Report changed files, commands actually run, test evidence and remaining limitations. Do not mark tickets complete on documentation alone.
