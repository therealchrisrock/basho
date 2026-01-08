#!/bin/bash
# validate-rubric.sh - Validate rubric YAML structure
# Usage: ./validate-rubric.sh <rubric-file>

set -e

RUBRIC_FILE="${1:-.claude/evals/*.yaml}"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

error() { echo -e "${RED}ERROR:${NC} $1"; }
warn() { echo -e "${YELLOW}WARN:${NC} $1"; }
ok() { echo -e "${GREEN}OK:${NC} $1"; }

validate_file() {
    local file="$1"
    local errors=0
    local warnings=0

    echo "Validating: $file"
    echo "---"

    # Check file exists
    if [[ ! -f "$file" ]]; then
        error "File not found: $file"
        return 1
    fi

    # Check YAML syntax (requires yq or python)
    if command -v python3 &> /dev/null; then
        if ! python3 -c "import yaml; yaml.safe_load(open('$file'))" 2>/dev/null; then
            error "Invalid YAML syntax"
            ((errors++))
        else
            ok "YAML syntax valid"
        fi
    else
        warn "python3 not found - skipping YAML validation"
    fi

    # Check required fields
    check_field() {
        local field="$1"
        if grep -q "^$field:" "$file"; then
            ok "Has '$field' field"
        else
            error "Missing required field: $field"
            ((errors++))
        fi
    }

    check_field "name"
    check_field "version"
    check_field "description"
    check_field "scope"
    check_field "criteria"
    check_field "passing"

    # Check name format (kebab-case)
    local name=$(grep "^name:" "$file" | sed 's/name: *//' | tr -d '"' | tr -d "'")
    if [[ "$name" =~ ^[a-z][a-z0-9-]*[a-z0-9]$ ]]; then
        ok "Name '$name' is valid kebab-case"
    else
        error "Name '$name' should be kebab-case (lowercase, hyphens, start/end alphanumeric)"
        ((errors++))
    fi

    # Check version format
    local version=$(grep "^version:" "$file" | sed 's/version: *//' | tr -d '"' | tr -d "'")
    if [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
        ok "Version '$version' is valid semver"
    else
        warn "Version '$version' should be semantic version (X.Y.Z)"
        ((warnings++))
    fi

    # Check scope type
    local scope_type=$(grep "type:" "$file" | head -1 | sed 's/.*type: *//' | tr -d '"' | tr -d "'")
    if [[ "$scope_type" =~ ^(content|behavior|both)$ ]]; then
        ok "Scope type '$scope_type' is valid"
    else
        error "Scope type should be 'content', 'behavior', or 'both'"
        ((errors++))
    fi

    # Check weights sum to 100
    if command -v python3 &> /dev/null; then
        local weight_sum=$(python3 -c "
import yaml
with open('$file') as f:
    data = yaml.safe_load(f)
criteria = data.get('criteria', {})
total = sum(c.get('weight', 0) for c in criteria.values())
print(total)
" 2>/dev/null || echo "error")

        if [[ "$weight_sum" == "100" ]]; then
            ok "Weights sum to 100"
        elif [[ "$weight_sum" == "error" ]]; then
            warn "Could not verify weight sum"
        else
            error "Weights sum to $weight_sum (should be 100)"
            ((errors++))
        fi
    fi

    # Check min_score
    local min_score=$(grep "min_score:" "$file" | sed 's/.*min_score: *//' | tr -d '"')
    if [[ "$min_score" =~ ^[0-9]+$ ]] && [[ "$min_score" -ge 0 ]] && [[ "$min_score" -le 100 ]]; then
        ok "min_score $min_score is valid (0-100)"
    else
        error "min_score should be 0-100"
        ((errors++))
    fi

    echo "---"

    if [[ $errors -gt 0 ]]; then
        echo -e "${RED}FAILED${NC}: $errors error(s), $warnings warning(s)"
        return 1
    elif [[ $warnings -gt 0 ]]; then
        echo -e "${YELLOW}PASSED${NC} with $warnings warning(s)"
        return 0
    else
        echo -e "${GREEN}PASSED${NC}"
        return 0
    fi
}

# Main
if [[ "$RUBRIC_FILE" == *"*"* ]]; then
    # Glob pattern - validate all matching files
    shopt -s nullglob
    files=($RUBRIC_FILE)
    if [[ ${#files[@]} -eq 0 ]]; then
        error "No rubric files found matching: $RUBRIC_FILE"
        exit 1
    fi

    total_errors=0
    for file in "${files[@]}"; do
        validate_file "$file" || ((total_errors++))
        echo ""
    done

    if [[ $total_errors -gt 0 ]]; then
        echo -e "${RED}$total_errors file(s) failed validation${NC}"
        exit 1
    fi
else
    validate_file "$RUBRIC_FILE"
fi
