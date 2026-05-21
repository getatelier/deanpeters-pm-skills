# Plan: Build Script and Makefile Targets for `.skill` Packaging

## PRD Reference

[docs/prds/skill-package-prd.md](../../docs/prds/skill-package-prd.md)

## Story Reference

[docs/plans/001-build-skill-files-script.md](./001-build-skill-files-script.md)

## Locked-in Architecture Decisions

- **AD-1**: `.skill` = ZIP with renamed extension. Cross-compatible with `aiskills` ecosystem.
- **AD-2**: Output directory is `dist/skills/`, separate from `dist/skill-zips/`.
- **AD-3**: Bash script, consistent with existing build toolchain.

## Files to Create

- `scripts/build-skill-files.sh`

## Files to Modify

- `Makefile` — add `package` and `clean-package` targets

## Ordered Task List

- [x] Create `scripts/build-skill-files.sh`:
  - `set -euo pipefail`
  - Detect `ROOT` from script location
  - Create `dist/skills/` if missing
  - Iterate `skills/*/` directories
  - Skip non-directories
  - Validate `SKILL.md` exists; warn and skip if missing
  - Run `zip -r "dist/skills/$(basename $dir).skill" "$dir"`
  - Log each packaged skill
  - Exit 0 on success
- [x] Make script executable: `chmod +x scripts/build-skill-files.sh`
- [x] Update `Makefile`:
  - Add `PACKAGE_SCRIPT := ./scripts/build-skill-files.sh`
  - Add `package:` target invoking `$(PACKAGE_SCRIPT)`
  - Add `clean-package:` target removing `dist/skills/*.skill`
  - Add both to `.PHONY`
- [x] Run `make clean-package` to verify cleanup
- [x] Run `make package` to verify all skills build
- [x] Verify `.skill` files are valid ZIPs: `unzip -t dist/skills/*.skill`
- [x] Run `make test lint type-check validate` to confirm no regressions

## Self-Validation Strategy

1. `make package` builds without errors
2. `ls dist/skills/*.skill | wc -l` equals number of skill directories in `skills/`
3. `unzip -t dist/skills/user-story.skill` passes
4. `make clean-package` removes all `.skill` files
5. `make test` passes
6. `make lint` passes
7. `make validate` passes

---

*Stage: synced*
*Next step: run `aet-ship`, then `post-ship-verify` to reach `merged`*
