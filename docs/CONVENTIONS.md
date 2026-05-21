# Conventions

Human-readable patterns for contributing to the PM Skills library.

## Project Structure

```
skills/<skill-name>/SKILL.md   # canonical skill definition
commands/<command-name>.md     # orchestration commands
catalog/                        # generated indexes (do not edit by hand)
docs/                           # usage guides and conventions
scripts/                        # validation, packaging, and tooling
app/                            # Streamlit playground (beta)
research/                       # reference essays that inform skills
```

## Naming

- Skill folders: lowercase kebab-case (`user-story`, `ai-product-readiness`)
- Frontmatter `name`: must match folder name exactly
- Command files: kebab-case (`plan-roadmap.md`, `write-prd.md`)
- Scripts: kebab-case with `.sh` or `.py` extension

## Markdown Style

- Use ATX-style headings (`#` not `##` underline)
- One sentence per line (soft wrap) — easier to diff
- Fenced code blocks with language tags
- Keep paragraphs short; use lists for sequential steps
- Frontmatter at the very top, delimited by `---`

## Code Style (Python)

- Target Python 3.10+
- Line length: 100 characters
- Double quotes for strings
- Type-annotate public functions
- Use `pathlib.Path` over `os.path`
- Use f-strings over `.format()` or `%`

## Error Handling

- Bash scripts: `set -euo pipefail`
- Python: raise specific exceptions; avoid bare `except:`
- Scripts should exit with non-zero on failure

## Testing Conventions

- Tests live in `tests/`
- Name: `test_<module>.py`
- Smoke tests are acceptable for lightweight scripts
- Prefer pytest fixtures for shared setup

## Git Workflow

- Branch naming:
  - `feat/<short-desc>` — new skills or features
  - `fix/<short-desc>` — bug fixes
  - `docs/<short-desc>` — documentation updates
  - `chore/<short-desc>` — tooling or maintenance
- Commit messages: imperative voice, conventional format (see `.gitmessage`)
- One logical change per PR
