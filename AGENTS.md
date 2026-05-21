# Repository Guidelines

## Operating Philosophy — Pedagogic and Practical in Equal Measure

As much as this repo is for adding skills to your agent, it's equally tasked to **help product managers become more awesome at their craft — and to help them send the ladder down to others.**

Skills here serve both goals simultaneously. The PM using a skill should finish knowing more than when they started — not just have a completed artifact. The reasoning embedded in a skill is what makes the output trustworthy, explainable, and transferable to the next person.

**ABC — Always Be Coaching** is a key governing principle.

This has direct implications for how you work in this repo as an agent:

- **Do not optimize for brevity at the cost of explanation.** Stripping learning scaffolding to tighten a skill is a defect, not an improvement.
- **Anti-patterns are load-bearing.** They teach the human what to watch for in the wild. Do not remove them.
- **Examples show reasoning, not just outputs.** A shorter example that hides the thinking is worse than a longer one that shows it.
- **The dual audience is always both:** the human PM building judgment and the AI agent executing the work. Never optimize for one at the expense of the other.

If you are making efficiency improvements, tighten fluff — not lessons. If you are unsure which is which, leave it in.

---

## Project Structure & Module Organization
- `skills/<skill-name>/SKILL.md` holds each skill. Skill folders use lowercase kebab-case names (e.g., `skills/user-story/SKILL.md`).
- `commands/<command-name>.md` holds reusable orchestration commands that chain local skills.
- `catalog/` holds generated indexes for fast browsing (`skills-by-type.md`, `commands.md`, and YAML indexes).
- `research/` contains reference essays that inform skills.
- `docs/` contains usage guides, including `docs/Using PM Skills with Codex.md`.
- `app/` contains the Streamlit (beta) playground (`app/main.py`) and setup docs (`app/STREAMLIT_INTERFACE.md`).
- `dist/` contains generated release artifacts. Do not edit generated files there directly.
- Root docs like `README.md`, `CONTRIBUTING.md`, `PLANS.md`, and `CLAUDE.md` explain catalog, contribution flow, and skill distillation.

## Build, Test, and Development Commands

This is a Markdown-first repository with lightweight validation and packaging scripts.

| Command | What it does |
| ------- | ------------ |
| `make install` | Install Python deps + pre-commit hooks |
| `make test` | Run pytest suite |
| `make lint` | Run ruff linter |
| `make format` | Run ruff formatter |
| `make type-check` | Run mypy on Python scripts |
| `make security-audit` | Run bandit + pip-audit |
| `make hooks` | Run all pre-commit hooks manually |
| `make validate` | Run skill validation + library tests |
| `make build-release` | Build all release artifacts |
| `make package` | Build `.skill` files for all skills (or `SKILL=name`, `TYPE=type`) |
| `make clean-package` | Remove built `.skill` files |
| `make clean` | Remove caches and build artifacts |
| `rg --files` | List all files quickly |
| `rg "SKILL.md"` | Find skill definitions |
| `./scripts/find-a-command.sh --list-all` | List available workflow commands |
| `streamlit run app/main.py` | Launch the Streamlit (beta) skill playground |

## Coding Style & Naming Conventions
- Write in Markdown with clear headings and short paragraphs.
- Skills must follow the standard sections: Purpose, Key Concepts, Application, Examples, Common Pitfalls, References.
- Include frontmatter fields (`name`, `description`, `type`) at the top of each skill file.
- Keep `name` <= 64 characters and `description` <= 200 characters for Claude web upload compatibility.
- Ensure the skill folder name matches the frontmatter `name` exactly (lowercase kebab-case).
- Use fenced code blocks with language tags for commands or templates.
- Keep language concise and opinionated; avoid filler.

### Interactive Skills
**What:** Multi-turn conversational flows that gather context through sequential questioning and offer intelligent next-step recommendations.

**Characteristics:**
- Asks questions one at a time (or in small batches)
- Uses answers to inform subsequent questions
- Offers **enumerated, context-aware recommendations** for next steps
- Allows user to select by number ("1", "2 & 4") or provide custom input
- Adapts based on user choices

## Testing Guidelines

- **Automated tests** exist in `tests/` for Python scripts (smoke tests).
- **Skill validation:** run `./scripts/validate-skills.sh` and `./scripts/test-library.sh` before PRs.
- **Manual checks:** ensure linked skill paths resolve, examples are accurate, and structure complies with the standard sections.
- **For Claude web upload:** ensure frontmatter is valid YAML and use the packaging helper to generate `Skill.md` copies.

## Operating Principle (Dogfood First)
- Use this repo's own definitions, scripts, and standards before making structural decisions.
- If deciding skill type/category, anchor to local criteria in `README.md`, `CLAUDE.md`, and relevant `SKILL.md` files.
- Prefer proving decisions with repo tools (`scripts/find-a-skill.sh`, `scripts/test-a-skill.sh`, `scripts/check-skill-metadata.py`) over opinion.
- Treat `skills/` as the canonical source of truth for all packaging.
- Preserve compatibility with Claude Desktop/Web, Claude Code, and Codex.
- Prefer small, maintainable Bash scripts over complex build systems.
- Do not rename skills unless necessary.

## Cross-Repo Boundary
- This repository is the shared PM skills library, not the Productside playbook distribution repo.
- Productside playbook skill content must be created/edited in `/Users/deanpeters/Code/productside_playbook_skills`.
- When supporting Productside work, treat this repo as read-only reference/tooling unless explicitly asked to change this repo.

## Claude Custom Skills Compatibility
- Claude web uploads require `Skill.md` (case-sensitive). Use `scripts/package-claude-skills.sh`.
- Any scripts under a skill should be deterministic, avoid network calls, and be documented in the skill.
- Review skills and scripts for safety before sharing or running.
- Do not delete existing Claude Code marketplace files such as `.claude-plugin/marketplace.json`.

## Codex Skill Guidance
When users ask for product management help, inspect available skills before improvising. Prefer the most specific skill.

Relevant topics include:
- discovery
- Jobs to be Done
- personas
- product strategy
- prioritization
- roadmaps
- PRDs
- user stories
- acceptance criteria
- AI product management
- agent workflows
- stakeholder alignment

These are product management coaching and artifact-generation workflows, not software engineering workflows.

## Commit & Pull Request Guidelines
- Commit messages use the imperative voice with a clear subject (e.g., `Add agent-orchestration-advisor skill`), sometimes followed by an issue tag and an em dash for context.
- Use the commit template: `git config commit.template .gitmessage`
- Branch naming:
  - `feat/<short-desc>` — new skills or features
  - `fix/<short-desc>` — bug fixes
  - `docs/<short-desc>` — documentation updates
  - `chore/<short-desc>` — tooling or maintenance
- PRs should include a short summary, link relevant issues, and note skill type (component/interactive/workflow).
- If adding a new skill, update the catalog in `README.md` to keep counts and tables accurate.

## Release Checklist
- Update skill counts and tables in `README.md`.
- Ensure new skills are linked in the correct section (Component/Interactive/Workflow).
- Spot-check cross-links from `README.md` and `CONTRIBUTING.md`.
- Confirm any renamed skills update paths and references.
- If Streamlit beta changed, update `app/STREAMLIT_INTERFACE.md`, `app/.env.example`, and release notes in `README.md`/`docs/announcements/`.

## AI Assistant Guardrails

### Forbidden

- Never add a new dependency without explicit justification and version pinning
- Never disable linter, formatter, or type-checker rules to make code pass — fix the root cause
- Never write Python code without corresponding tests (unless explicitly asked to prototype)
- Never modify generated files (lock files, migration files, catalog artifacts) by hand
- Never commit secrets, API keys, or `.env` files
- Never introduce new patterns/abstractions without checking existing ones first
- Never remove anti-patterns, examples, or explanatory scaffolding from skills in the name of brevity
- Never plan and implement in the same session; clear context between phases

### Mandatory

- Always run the full test suite (`make test`) before claiming a task is complete
- Always update `AGENTS.md` if you change architectural patterns or tooling
- Always use factories/fixtures for test data, never hardcode domain values
- Always type-annotate public functions; dynamic typing is banned except at explicit boundaries
- Always prefer composition over inheritance
- Always keep functions small and focused; extract helpers rather than nesting logic
- Always produce a PRD before writing code for any feature >1 day of work
- Always review the plan.md before implementation; never skip human validation
- Always run self-validation (`make lint type-check test`) before declaring a task complete
- Always update `.agents/learnings.jsonl` after a bug or misalignment

### Agentic Workflow Guardrails

- Use `docs/product-briefs/` for product briefs, `docs/plans/` for plan.md files, and `docs/prds/` for PRDs
- Use sub-agents for research; keep main context clean
- Load `.agents/reference/` docs only when working on the relevant task type
- Prefer editing existing files over creating new ones
- Preserve existing conventions when they conflict with "best practice" — document the deviation in `AGENTS.md`

## Context Budget

- Keep `AGENTS.md` under 200 lines; detailed rules live in `.agents/reference/`
- Prime command: load only core files + recent commits, not the full codebase
- Planning session: free-form conversation OK, but clear before implementing
- Sub-agents: use for any research consuming >50k tokens
- If context feels "full" (agent repeating itself, missing obvious things), clear and restart

## Skill Quality Expectations
- **Pedagogic first:** The PM using this skill should know more when they finish than when they started.
- Agent-ready, self-contained, and practical.
- Include at least one concrete example that shows reasoning, not just output.
- Include at least one explicit anti-pattern — this is not optional decoration.
- Define jargon on first use and keep tradeoffs explicit.
- Do not remove explanation, anti-patterns, or examples in the name of brevity. That is the mission, not the padding.
