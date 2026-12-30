# AGENTS.md — autonomous coding instructions

## Repository and scope
Work ONLY in Mazufa/Mazufa-HDD-Diagnostics-Repair, on feature/initial-development (draft PR #1). This is not Mazufa Local AI or Dataholvi2. Do not modify other repositories, create unrelated projects, merge to main, release, deploy, install software globally or incur costs without explicit owner approval.

## Read before implementation
1. [README.md](README.md)
2. [docs/PROJECT_PLAN.md](docs/PROJECT_PLAN.md)
3. [docs/IMPLEMENTATION_GUIDE.md](docs/IMPLEMENTATION_GUIDE.md)
4. [docs/PROTOTYPE_AUDIT.md](docs/PROTOTYPE_AUDIT.md)
5. [docs/LIVE_DIAGNOSTICS_DASHBOARD.md](docs/LIVE_DIAGNOSTICS_DASHBOARD.md)
6. [BACKLOG.json](BACKLOG.json)
7. Existing source modules, test files and CI config. Inspect git status and latest commit; continue current work rather than replan.

## Execution loop
- Check BACKLOG.json next_task and dependencies. Take first pending safe unblocked task; if a task is already in_progress inspect work and evidence before continuing. Record blocker if unable to proceed; work on independent safe tasks if possible.
- Use small, reviewable increments. Preserve existing behavior with tests; add deterministic tests alongside new code. Do not alter unrelated files, rewrite branch history or overwrite owner work. Run applicable regressions and report actual commands/outcomes.
- Update BACKLOG.json: task status, blockers and evidence (test commands, result, relevant commit or PR references; no secrets). Set next_task to a remaining eligible task or null with reason if blocked/finished. Do not mark a task done until its acceptance criteria and applicable tests have evidence. If Windows unavailable, leave Windows verification pending; do not claim passed.
- A documentation-only task may be done once verified; implementation tasks require actual working code and tests. Do not implement beyond approved scope or bypass blockers. Keep docs, tests, and task status synchronized.
- Commit changes to existing feature branch, keep PR #1 draft, report files, actual commits, test results, open risks and next step. Do not merge main. Use no paid services or unapproved production deployment.

## Mandatory safety
Read-only by default; mock/synthetic development and CI. Absolutely no real-device write, erasure, formatting, pool deletion, firmware modification, automatic remapping, or running on production/backup drives. Do not autonomously execute real hardware tests; supervised separately approved hardware only. No fixed paths or identifiers, no drive-letter-only selection, no silent resume on device replacement. Enforce recovery readiness, identity, report destination and conservative thermal/health policy before any intensive operation. Simulation only on generated disposable images; do not expose raw write operation. Prefer one intensive job; parallelism restricted as detailed in implementation guide. Never run old prototypes unchanged.

## Privacy and licensing
Public repo: no private backup paths, personal data, device serials, secrets, logs or original private prototypes. Use synthetic fixtures. GPL-3.0; verify dependency provenance/license and record decisions. No auto-download/installation without approval.

## Initial action
Start P0-01: verify repository/branch and existing modules; run safe baseline synthetic tests on approved Windows environment if available. Then P1-01/P1-02. The full guide and backlog describe subsequent work; no need to reopen ChatGPT conversation or private handbook. If missing source access prevents a planned reuse, document blocker and request sanitized source rather than inventing access or results.
