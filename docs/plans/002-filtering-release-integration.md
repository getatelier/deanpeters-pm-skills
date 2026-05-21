# Story 2: Filtering, Release Integration, and Documentation

## Parent

[docs/prds/skill-package-prd.md](../../docs/prds/skill-package-prd.md)

## What to build

Add filtering capabilities to the build script, wire `.skill` generation into the release pipeline, and document the new format.

## Acceptance criteria

- [ ] `scripts/build-skill-files.sh` supports `--skill <name>` to build one skill
- [ ] `scripts/build-skill-files.sh` supports `--type <component|interactive|workflow>` to filter by skill type
- [ ] `scripts/build-skill-files.sh` supports `--output <dir>` to override `dist/skills/`
- [ ] `make package SKILL=user-story` passes through to script
- [ ] `make package TYPE=workflow` passes through to script
- [ ] `scripts/build-release.sh` calls `make package` as step 5
- [ ] Release artifact copy includes `dist/skills/` in `dist/release/`
- [ ] `docs/RELEASE-PACKAGING.md` documents the `.skill` format and build command
- [ ] `README.md` updated to mention `.skill` files in the packaging/distribution section

## Technical notes

- Skill type filtering reads frontmatter `type:` field from `SKILL.md`
- Update step numbering in `build-release.sh` (currently 4 steps, becomes 5)
- Keep `dist/skills/` separate from `dist/skill-zips/` to avoid confusion

## Blocked by

- Story 1: Build Script and Makefile Targets for `.skill` Packaging
