.PHONY: install dev test lint format type-check security-audit clean hooks catalog package clean-package

PYTHON := python3
PIP := $(PYTHON) -m pip

# ── Setup ────────────────────────────────────────────────────────────────────
install:
	$(PIP) install -r app/requirements.txt
	$(PIP) install -r app/requirements-dev.txt
	pre-commit install

dev:
	streamlit run app/main.py

# ── Quality gates ────────────────────────────────────────────────────────────
test:
	$(PYTHON) -m pytest tests/

lint:
	ruff check .

format:
	ruff format .

type-check:
	mypy .

security-audit:
	bandit -r scripts/ app/ -c pyproject.toml
	pip-audit -r app/requirements.txt

# ── Catalog / release ────────────────────────────────────────────────────────
catalog:
	$(PYTHON) scripts/generate-catalog.py

validate:
	./scripts/validate-skills.sh
	./scripts/test-library.sh

build-release:
	./scripts/build-release.sh

# ── Skill packaging ──────────────────────────────────────────────────────────
package:
	./scripts/build-skill-files.sh \
		$(if $(SKILL),--skill $(SKILL)) \
		$(if $(TYPE),--type $(TYPE)) \
		$(if $(OUTPUT),--output $(OUTPUT))

clean-package:
	rm -rf dist/skills/*.skill

# ── Hooks ────────────────────────────────────────────────────────────────────
hooks:
	pre-commit run --all-files

# ── Clean ────────────────────────────────────────────────────────────────────
clean:
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name '*.pyc' -delete
	find . -type f -name '*.pyo' -delete
	rm -rf .mypy_cache .pytest_cache .ruff_cache dist/
