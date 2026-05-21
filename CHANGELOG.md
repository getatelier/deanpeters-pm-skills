# Changelog

## 0.1.1 — 2026-05-21

### Added
- `.skill` packaging: `scripts/build-skill-files.sh` packages all skills into platform-neutral ZIP archives with `.skill` extension
- Makefile with standard targets: `test`, `lint`, `format`, `type-check`, `security-audit`, `validate`, `package`, `clean-package`
- Python dev tooling: `pyproject.toml`, `ruff`, `mypy`, `pytest`, `bandit`, `pre-commit`
- Smoke tests for Python scripts in `tests/`
- Agent workflow infrastructure: `.agents/` directory with templates, reference docs, and work queue
- AI assistant guardrails and context budget in `AGENTS.md`
- Commit message template (`.gitmessage`) and branch naming conventions
- Architecture Decision Record (ADR) template and conventions doc

### Changed
- Integrated `.skill` build into release pipeline (`build-release.sh` and GitHub Actions)
- Applied `ruff` formatting and `mypy` type annotations across all Python scripts
- Updated `README.md` and `docs/RELEASE-PACKAGING.md` to document `.skill` format
- Regenerated catalogs to reflect 49 skills
