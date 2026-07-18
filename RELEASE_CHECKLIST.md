# Release Checklist

Run this checklist before publishing to GitHub.

## Repository

- [ ] `LICENSE` exists and matches intended open-source policy.
- [ ] `.gitignore` exists.
- [ ] `.DS_Store` and temporary files are not tracked.
- [ ] `README.md` has a clear Quick Start.
- [ ] `docs/QUICK_DEMO.md` and `docs/BEFORE_AFTER.md` exist.
- [ ] `CONTRIBUTING.md` exists.
- [ ] `CHANGELOG.md` exists.
- [ ] GitHub Actions public-ready workflow exists.
- [ ] Issue templates and PR template exist.

## Public Boundary

- [ ] No private absolute paths.
- [ ] No local private skill names.
- [ ] No real customer data, private company names, screenshots, or secrets.
- [ ] External sources are described as references, not endorsements.
- [ ] No copied external prose without license confirmation.

## Skills

- [ ] All public skills use `pm-workbench-*`.
- [ ] Every skill has `SKILL.md`.
- [ ] Every `SKILL.md` includes required sections.
- [ ] High-value core skills include `examples/minimal-example.md`.
- [ ] Prototype output skill exposes user-facing prototype output, not internal generation machinery.

## Examples

- [ ] Every example has files from `00_原始需求.md` to `09_复盘.md`.
- [ ] Requirement cards include known data and missing data.
- [ ] Prototype folder includes `index.html`.
- [ ] Prototype notes mark automatic vs manual interaction boundaries.
- [ ] `python3 scripts/prototype-smoke-test.py` passes.
- [ ] Example states that data is fictional.

## Verification

- [ ] `bash scripts/check-public-ready.sh` passes.
- [ ] Prototype-PRD alignment is completed before PRD review.
- [ ] P0 acceptance criteria are independently testable.
- [ ] At least one prototype has been manually clicked through before a tagged release.
- [ ] README links are correct.
- [ ] GitHub repository description and topics are set.
