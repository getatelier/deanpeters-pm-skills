# PRD: `make package` — Build `.skill` Files for All Skills

## Executive Summary

Add a `make package` command (and underlying script) that packages every skill in `skills/` into a platform-neutral `.skill` file — a ZIP archive with the `.skill` extension containing the skill's full folder contents. This provides a simple, single-file distribution format that complements the existing Claude Desktop packs, Codex bundles, and skill-zips.

## Mission

Enable maintainers and consumers to produce and share individual skill files with one command, using a format that is immediately recognizable and loadable by AI agent platforms that support `.skill` file ingestion.

## Target Users

- **Maintainers** — building release artifacts
- **Power users** — cherry-picking individual skills for custom agent setups
- **Platform integrators** — consuming skills programmatically from a well-known file format

## Scope

### In Scope

- `make package` target in root `Makefile`
- `./scripts/build-skill-files.sh` — build script that produces `.skill` files
- Output directory: `dist/skills/` (one `.skill` file per skill)
- Inclusion of full skill folder: `SKILL.md`, `examples/`, `templates/`, `scripts/`, etc.
- Support for `--all` (default), `--skill <name>`, `--type <component|interactive|workflow>`
- `make clean-package` target to remove built `.skill` files
- Integration into `make build-release` (call `make package` as a step)

### Out of Scope

- New AI platform integration (the format is platform-neutral ZIP)
- Modifying existing `skills/` content or structure
- Changing Claude Desktop, Codex, or skill-zip build processes
- Auto-upload to any marketplace or registry
- Compression level tuning or encryption

## User Stories

1. **As a maintainer**, I want to run `make package` so that I get a `.skill` file for every skill in `skills/`.
2. **As a maintainer**, I want to run `make package SKILL=user-story` so that I build only one skill's `.skill` file.
3. **As a maintainer**, I want to run `make package TYPE=workflow` so that I build only workflow-type skills.
4. **As a CI pipeline**, I want `make package` to exit non-zero on failure and log what it built, so that I can trust the artifact generation.

## Acceptance Criteria

- [ ] `make package` creates `dist/skills/<skill-name>.skill` for every skill in `skills/`
- [ ] Each `.skill` file is a valid ZIP archive containing the full skill folder
- [ ] `make package SKILL=user-story` builds only `dist/skills/user-story.skill`
- [ ] `make package TYPE=workflow` builds only skills with `type: workflow` frontmatter
- [ ] `make clean-package` removes `dist/skills/*.skill`
- [ ] `./scripts/build-release.sh` calls `make package` as step 5
- [ ] Script exits 0 on success, non-zero on any failure
- [ ] All existing quality gates (`make test`, `make lint`, `make validate`) still pass

## Technical Notes

### Format

A `.skill` file is a **ZIP archive** with the extension renamed from `.zip` to `.skill`.

```text
user-story.skill  (ZIP)
├── SKILL.md
├── examples/
│   └── ...
└── template.md
```

This is intentionally identical to the format used by the `aiskills` ecosystem, ensuring cross-compatibility.

### Implementation Approach

Create `scripts/build-skill-files.sh` with behavior modeled after `scripts/zip-a-skill.sh` but simpler:

- Iterate `skills/*/` directories
- Validate each has `SKILL.md`
- Run `zip -r "dist/skills/$(basename $dir).skill" "$dir"`
- Support filtering by name and type via CLI flags
- The `Makefile` target passes through `SKILL=` and `TYPE=` environment variables

### Makefile Integration

```makefile
.PHONY: package clean-package

PACKAGE_SCRIPT := ./scripts/build-skill-files.sh

package:
	$(PACKAGE_SCRIPT) \
		$(if $(SKILL),--skill $(SKILL)) \
		$(if $(TYPE),--type $(TYPE))

clean-package:
	rm -rf dist/skills/*.skill
```

### build-release.sh Integration

Add as step 5 in `./scripts/build-release.sh`:

```bash
echo
echo "[5/5] Building .skill files"
make package
```

Update step numbering and artifact copy logic to include `dist/skills/` in the release directory.

## Risks & Mitigations

| Risk | Likelihood | Impact | Mitigation |
| ---- | ---------- | ------ | ---------- |
| `dist/skills/` collides with `dist/skill-zips/` naming | Low | Low | Use `dist/skills/` for `.skill`, keep `dist/skill-zips/` for `.zip` |
| ZIP command not available in CI | Low | High | Already required by `zip-a-skill.sh`; CI has it |
| Skill frontmatter type field missing | Medium | Low | Skip type filter for that skill, log warning |

## Open Questions

- Should `.skill` files be included in the master `Product-Manager-Skills-*-release.zip`? (Yes — assumed in scope.)
- Should we add a `--output` flag to the script? (Yes — default to `dist/skills/`, overridable.)

## Architecture Decisions

- **AD-1**: `.skill` = ZIP with renamed extension. Keeps it simple and compatible with existing tooling.
- **AD-2**: Separate `dist/skills/` directory. Avoids confusion with `dist/skill-zips/` (Claude upload ZIPs).
- **AD-3**: Bash script, not Python. Consistent with existing build scripts; no new dependency.

---

*Stage: synced*
*Next step: run `aet-ship`, then `post-ship-verify` to reach `merged`*
