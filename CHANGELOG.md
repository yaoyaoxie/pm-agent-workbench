# Changelog

## 2026-07-18

### Added

- Created the first public-facing project structure for the product manager Agent workbench.
- Added 12 public `pm-workbench-*` skills.
- Added workspace, agents, templates, docs, sources, examples, and runs.
- Added B2B SaaS permission approval example.
- Added B2B SaaS customer health warning example.
- Added MIT license, contribution guide, release checklist, roadmap, FAQ, architecture notes, and public readiness script.
- Added GitHub-facing repository naming, description guidance, issue templates, and PR template.
- Added GitHub Actions public-readiness workflow.
- Added directory-level README files for templates, agents, docs, scripts, and sources.
- Added ZIP download usage path for users who do not use git.
- Added `scripts/prototype-smoke-test.py` and wired it into public readiness checks.
- Added `docs/QUICK_DEMO.md` and `docs/BEFORE_AFTER.md`.
- Added `examples/SCENARIO_CATALOG.md`.
- Added `scripts/create-workspace.sh`.
- Added minimal examples for seven core skills.

### Changed

- Upgraded PRD writing into a Product Spec flow.
- Added P0 / P1 / P2 priority, Leading Indicator / Lagging Outcome, Open Questions with owner and blocking state, Given / When / Then acceptance criteria, and scope control with V1 / V2 / Parking Lot.
- Clarified README and PROJECT_MAP public package structure.
- Made `sources/外部权威来源吸收说明.md` the canonical external-source absorption note.
- Documented skill subdirectories as first-release extension surfaces.
- Improved README first-run guidance with workflow diagram, demo links, and value explanation.
- Added known data / missing data fields to requirement intake.
- Added automatic vs manual interaction boundary notes to prototype output.
- Made prototype-PRD alignment an explicit pre-review gate.

### Fixed

- Fixed a prototype interaction issue where hidden modals intercepted clicks by adding `[hidden] { display: none !important; }`.
- Excluded local `runs/` records from GitHub tracking.
- Made `scripts/check-public-ready.sh` fall back to `grep` when ripgrep is unavailable.
- Clarified that browser interaction checks were local smoke checks and that the repository does not yet include Playwright tests.
- Made public readiness checks scan hidden files for private path leaks while excluding `.git/`.
- Added `.claude/` to `.gitignore` to avoid committing local Claude configuration.
