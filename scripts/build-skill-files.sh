#!/usr/bin/env bash
#
# build-skill-files.sh — Package all skills into .skill files (ZIP archives).
#
# Usage:
#   ./scripts/build-skill-files.sh
#   ./scripts/build-skill-files.sh --all
#   ./scripts/build-skill-files.sh --skill user-story
#   ./scripts/build-skill-files.sh --type workflow
#   ./scripts/build-skill-files.sh --output dist/custom/

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SKILLS_DIR="$ROOT/skills"
OUTPUT_DIR="$ROOT/dist/skills"

SKILL_FILTER=""
TYPE_FILTER=""

print_help() {
    cat <<EOF
Usage: $0 [OPTIONS]

Package skills into .skill files (ZIP archives with .skill extension).

Options:
  --all            Build all skills (default if no filters given)
  --skill <name>   Build only one skill by name
  --type <type>    Build only skills of type: component|interactive|workflow
  --output <dir>   Output directory (default: dist/skills)
  --help           Show this help
EOF
}

skill_type_for_name() {
    local skill_name="$1"
    local skill_file="$SKILLS_DIR/$skill_name/SKILL.md"

    if [[ ! -f "$skill_file" ]]; then
        return 1
    fi

    awk '
        BEGIN { in_frontmatter = 0 }
        NR == 1 && $0 == "---" { in_frontmatter = 1; next }
        in_frontmatter && $0 == "---" { exit }
        in_frontmatter && $0 ~ /^type:[[:space:]]*/ {
            sub(/^type:[[:space:]]*/, "", $0)
            print $0
            exit
        }
    ' "$skill_file"
}

parse_args() {
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --all)
                shift
                ;;
            --skill)
                if [[ -z "${2:-}" || "${2:-}" == -* ]]; then
                    echo "Error: --skill requires a value." >&2
                    exit 1
                fi
                SKILL_FILTER="$2"
                shift 2
                ;;
            --type)
                if [[ -z "${2:-}" || "${2:-}" == -* ]]; then
                    echo "Error: --type requires a value." >&2
                    exit 1
                fi
                TYPE_FILTER="$2"
                shift 2
                ;;
            --output)
                if [[ -z "${2:-}" || "${2:-}" == -* ]]; then
                    echo "Error: --output requires a value." >&2
                    exit 1
                fi
                OUTPUT_DIR="$2"
                shift 2
                ;;
            --help|-h)
                print_help
                exit 0
                ;;
            *)
                echo "Error: Unknown option '$1'." >&2
                print_help >&2
                exit 1
                ;;
        esac
    done
}

main() {
    parse_args "$@"

    if ! command -v zip >/dev/null 2>&1; then
        echo "Error: 'zip' command not found. Install zip and retry." >&2
        exit 1
    fi

    if [[ ! -d "$SKILLS_DIR" ]]; then
        echo "Error: skills directory not found at: $SKILLS_DIR" >&2
        exit 1
    fi

    # Resolve relative output dir
    if [[ "$OUTPUT_DIR" != /* ]]; then
        OUTPUT_DIR="$ROOT/$OUTPUT_DIR"
    fi

    mkdir -p "$OUTPUT_DIR"

    local found=0
    local packaged=0

    for skill_dir in "$SKILLS_DIR"/*; do
        [[ -d "$skill_dir" ]] || continue

        local skill_name
        skill_name="$(basename "$skill_dir")"

        # --skill filter
        if [[ -n "$SKILL_FILTER" && "$skill_name" != "$SKILL_FILTER" ]]; then
            continue
        fi

        # Validate SKILL.md exists
        if [[ ! -f "$skill_dir/SKILL.md" ]]; then
            echo "Warning: Missing SKILL.md in skills/$skill_name — skipping." >&2
            continue
        fi

        # --type filter
        if [[ -n "$TYPE_FILTER" ]]; then
            local skill_type
            skill_type="$(skill_type_for_name "$skill_name" || true)"
            if [[ "$skill_type" != "$TYPE_FILTER" ]]; then
                continue
            fi
        fi

        found=$((found + 1))
        local out_path="$OUTPUT_DIR/$skill_name.skill"

        rm -f "$out_path"
        (cd "$SKILLS_DIR" && zip -qr "$out_path" "$skill_name")
        echo "✓ Packaged: ${out_path#$ROOT/}"
        packaged=$((packaged + 1))
    done

    if [[ "$found" -eq 0 ]]; then
        echo "Error: No skills matched the requested filters." >&2
        exit 1
    fi

    echo "Done. Packaged $packaged skill(s) into: ${OUTPUT_DIR#$ROOT/}"
}

main "$@"
