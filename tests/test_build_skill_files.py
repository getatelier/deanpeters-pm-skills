"""Smoke tests for scripts/build-skill-files.sh"""

import subprocess
from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parents[1]
SCRIPT = PROJECT_ROOT / "scripts" / "build-skill-files.sh"


def test_script_runs_without_errors() -> None:
    """The skill packager should run and exit 0 on the current repo."""
    result = subprocess.run(
        [str(SCRIPT), "--all"],
        cwd=PROJECT_ROOT,
        capture_output=True,
        text=True,
    )
    assert result.returncode == 0, f"stdout: {result.stdout}\nstderr: {result.stderr}"


def test_skill_filter_builds_single_skill() -> None:
    """The --skill filter should package exactly one skill."""
    result = subprocess.run(
        [str(SCRIPT), "--skill", "user-story"],
        cwd=PROJECT_ROOT,
        capture_output=True,
        text=True,
    )
    assert result.returncode == 0, f"stdout: {result.stdout}\nstderr: {result.stderr}"
    assert "Packaged 1 skill" in result.stdout


def test_type_filter_builds_matching_skills() -> None:
    """The --type filter should only package skills of that type."""
    result = subprocess.run(
        [str(SCRIPT), "--type", "workflow"],
        cwd=PROJECT_ROOT,
        capture_output=True,
        text=True,
    )
    assert result.returncode == 0, f"stdout: {result.stdout}\nstderr: {result.stderr}"
    assert "Packaged" in result.stdout
