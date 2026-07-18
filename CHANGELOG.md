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

### Changed

- Upgraded PRD writing into a Product Spec flow.
- Added P0 / P1 / P2 priority, Leading Indicator / Lagging Outcome, Open Questions with owner and blocking state, Given / When / Then acceptance criteria, and scope control with V1 / V2 / Parking Lot.

### Fixed

- Fixed a prototype interaction issue where hidden modals intercepted clicks by adding `[hidden] { display: none !important; }`.
- Excluded local `runs/` records from GitHub tracking.
