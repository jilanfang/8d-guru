#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

echo "==> 8d-guru skill integrity check"

errors=0

check_file() {
    if [ -f "$1" ]; then
        echo "  ✅ $1"
    else
        echo "  ❌ MISSING: $1"
        errors=$((errors + 1))
    fi
}

check_frontmatter() {
    if head -5 "$1" | grep -q "^---$"; then
        echo "  ✅ $1 (frontmatter ok)"
    else
        echo "  ❌ $1: missing or invalid YAML frontmatter"
        errors=$((errors + 1))
    fi
}

echo ""
echo "Core files..."
check_file "SKILL.md"
check_file "README.md"
check_file "LICENSE"
check_file "constraints.txt"
check_file "llms.txt"
check_file ".gitignore"

echo ""
echo "SKILL.md frontmatter..."
check_frontmatter "SKILL.md"

echo ""
echo "Docs..."
check_file "docs/AGENTS.md"
check_file "docs/INTAKE.md"
check_file "docs/gates.md"
check_file "docs/deliverables.md"

echo ""
echo "Methodology (D0-D8)..."
for d in d0 d1 d2 d3 d4 d5 d6 d7 d8; do
    check_file "docs/methodology/${d}.md"
done

echo ""
echo "Prompts..."
check_file "docs/prompts/intake.md"

for d in d0 d1 d2 d3 d4 d5 d6 d7 d8; do
    case $d in
        d0) count=4 ;;
        d1) count=5 ;;
        d2) count=6 ;;
        d3) count=5 ;;
        d4) count=6 ;;
        d5) count=5 ;;
        d6) count=4 ;;
        d7) count=3 ;;
        d8) count=3 ;;
    esac
    for i in $(seq 1 $count); do
        check_file "docs/prompts/${d}-q${i}.md"
    done
done

echo ""
echo "Example..."
check_file "docs/examples/usb-no-output.md"

echo ""
# Verify no .py files, no pyproject.toml
echo "No-python check..."
py_files=$(find . -name "*.py" -not -path "./.git/*" 2>/dev/null | wc -l | tr -d ' ')
if [ "$py_files" -eq 0 ]; then
    echo "  ✅ No .py files found"
else
    echo "  ❌ Found $py_files .py file(s):"
    find . -name "*.py" -not -path "./.git/*"
    errors=$((errors + 1))
fi

if [ -f "pyproject.toml" ]; then
    echo "  ❌ pyproject.toml found (should not exist in a pure-markdown skill)"
    errors=$((errors + 1))
else
    echo "  ✅ No pyproject.toml"
fi

echo ""
if [ "$errors" -eq 0 ]; then
    echo "==> ✅ All checks passed. 8d-guru is ready."
else
    echo "==> ❌ $errors check(s) failed."
    exit 1
fi
