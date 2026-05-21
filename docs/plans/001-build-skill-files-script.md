# Story 1: Build Script and Makefile Targets for `.skill` Packaging

## Parent

[docs/prds/skill-package-prd.md](../../docs/prds/skill-package-prd.md)

## What to build

Create the core packaging infrastructure: a Bash script that packages every skill in `skills/` into a `.skill` file (ZIP with renamed extension), plus Makefile targets to invoke it cleanly.

## Acceptance criteria

- [ ] `scripts/build-skill-files.sh` exists and is executable
- [ ] Script iterates all `skills/*/` directories and packages each into `dist/skills/<name>.skill`
- [ ] Script validates that each skill directory contains `SKILL.md`; skips and warns if missing
- [ ] Script exits 0 on success, non-zero on any failure
- [ ] `make package` invokes the script and builds all skills
- [ ] `make clean-package` removes `dist/skills/*.skill`
- [ ] Each `.skill` file is a valid ZIP archive (verified by `unzip -t`)
- [ ] Existing quality gates (`make test`, `make lint`, `make validate`) still pass

## Technical notes

- Use `zip -r` for packaging (already required by `zip-a-skill.sh`)
- Create `dist/skills/` if it doesn't exist
- Model script structure after `scripts/zip-a-skill.sh` but simpler (no presets, no temp dirs)
- Script should log each skill packaged: `Packaged: dist/skills/<name>.skill`

## Blocked by

None — can start immediately.
