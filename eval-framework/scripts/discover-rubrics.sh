#!/bin/bash
# discover-rubrics.sh - Find and list available rubrics
# Usage: ./discover-rubrics.sh [directory]

set -e

SEARCH_DIR="${1:-.claude/evals}"

# Colors
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${CYAN}Discovering rubrics in: ${SEARCH_DIR}${NC}"
echo ""

# Check if directory exists
if [[ ! -d "$SEARCH_DIR" ]]; then
    echo -e "${YELLOW}Directory not found: $SEARCH_DIR${NC}"
    echo ""
    echo "To create rubrics directory:"
    echo "  mkdir -p .claude/evals"
    echo ""
    echo "To create a new rubric:"
    echo "  /eval-create <rubric-name>"
    exit 0
fi

# Find all YAML files
shopt -s nullglob
yaml_files=("$SEARCH_DIR"/*.yaml "$SEARCH_DIR"/*.yml)

if [[ ${#yaml_files[@]} -eq 0 ]]; then
    echo -e "${YELLOW}No rubrics found in $SEARCH_DIR${NC}"
    echo ""
    echo "To create a new rubric:"
    echo "  /eval-create <rubric-name>"
    exit 0
fi

echo -e "${GREEN}Found ${#yaml_files[@]} rubric(s):${NC}"
echo ""

# Parse and display each rubric
for file in "${yaml_files[@]}"; do
    filename=$(basename "$file")

    # Extract info using grep (portable)
    name=$(grep "^name:" "$file" 2>/dev/null | head -1 | sed 's/name: *//' | tr -d '"' | tr -d "'" || echo "unknown")
    version=$(grep "^version:" "$file" 2>/dev/null | head -1 | sed 's/version: *//' | tr -d '"' | tr -d "'" || echo "?")

    # Extract first line of description
    description=$(grep -A1 "^description:" "$file" 2>/dev/null | tail -1 | sed 's/^ *//' | head -c 60 || echo "No description")
    if [[ ${#description} -eq 60 ]]; then
        description="${description}..."
    fi

    # Extract scope type
    scope_type=$(grep "type:" "$file" 2>/dev/null | head -1 | sed 's/.*type: *//' | tr -d '"' | tr -d "'" || echo "?")

    # Count criteria
    if command -v python3 &> /dev/null; then
        criteria_count=$(python3 -c "
import yaml
with open('$file') as f:
    data = yaml.safe_load(f)
print(len(data.get('criteria', {})))
" 2>/dev/null || echo "?")
    else
        criteria_count=$(grep -c "^  [a-z]" "$file" 2>/dev/null || echo "?")
    fi

    # Extract min_score
    min_score=$(grep "min_score:" "$file" 2>/dev/null | sed 's/.*min_score: *//' | tr -d '"' || echo "?")

    echo -e "  ${CYAN}$name${NC} (v$version)"
    echo "    File: $filename"
    echo "    Scope: $scope_type | Criteria: $criteria_count | Min Score: $min_score"
    echo "    $description"
    echo ""
done

echo "---"
echo "Usage:"
echo "  /eval-run <rubric-name> [file-or-content]"
echo "  /eval-create <rubric-name> [--from <source-file>]"
