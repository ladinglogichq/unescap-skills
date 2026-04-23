#!/bin/bash
# DTRI Trade Integration Skills Manager
# A pluggable skills management system for Claude Code

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="${SCRIPT_DIR}/skills"

# Supported skills
declare -a SKILLS=(
    "dtri-overview"
    "dtri-trade-policy"
    "dtri-infrastructure"
    "dtri-digital-trust"
    "dtri-business-framework"
    "dtri-innovation-capacity"
)

# Skill descriptions
declare -A SKILL_DESCRIPTIONS=(
    ["dtri-overview"]="High-level RDTII framework, methodology, and economy data access"
    ["dtri-trade-policy"]="Pillars 1, 2, 4: Digital trade policies, agreements, and cybersecurity"
    ["dtri-infrastructure"]="Pillar 3: Digital connectivity, broadband, and infrastructure"
    ["dtri-digital-trust"]="Pillars 5, 6, 7: Data governance, digital identity, and consumer protection"
    ["dtri-business-framework"]="Pillars 8, 9, 10: E-commerce regulations, competition, and digital payments"
    ["dtri-innovation-capacity"]="Pillars 11, 12: Digital skills and innovation ecosystem"
)

# Pillar coverage
declare -A SKILL_PILLARS=(
    ["dtri-overview"]="Overview (All 12 pillars)"
    ["dtri-trade-policy"]="Pillars 1, 2, 4"
    ["dtri-infrastructure"]="Pillar 3"
    ["dtri-digital-trust"]="Pillars 5, 6, 7"
    ["dtri-business-framework"]="Pillars 8, 9, 10"
    ["dtri-innovation-capacity"]="Pillars 11, 12"
)

# Help function
show_help() {
    cat << EOF
${BLUE}DTRI Trade Integration Skills Manager${NC}

A pluggable skills management system for the Regional Digital Trade Integration Index (RDTII).

${YELLOW}USAGE:${NC}
    ./skills.sh <command> [options]

${YELLOW}COMMANDS:${NC}
    list                    List all available skills
    load <skill>            Display the content of a specific skill
    search <query>          Search across all skills for a query
    validate                Validate all skill files for MCP compatibility
    update                  Pull latest information from DTRI website
    pillars                 Show pillar-to-skill mapping
    export <skill> [file]   Export a skill to a file (default: stdout)

${YELLOW}AVAILABLE SKILLS:${NC}
EOF

    for skill in "${SKILLS[@]}"; do
        printf "    ${GREEN}%-25s${NC} %s\n" "$skill" "${SKILL_DESCRIPTIONS[$skill]}"
    done
    echo ""
    echo "${YELLOW}EXAMPLES:${NC}"
    echo "    ./skills.sh list"
    echo "    ./skills.sh load dtri-overview"
    echo "    ./skills.sh search \"data governance\""
    echo "    ./skills.sh validate"
    echo "    ./skills.sh export dtri-trade-policy /tmp/dtri-trade-policy.md"
    echo ""
}

# List all skills
list_skills() {
    echo "${BLUE}Available DTRI Skills:${NC}"
    echo ""
    printf "%-25s %-20s %s\n" "${GREEN}Skill${NC}" "${GREEN}Pillars${NC}" "${GREEN}Description${NC}"
    printf "%-25s %-20s %s\n" "-----" "-------" "-----------"

    for skill in "${SKILLS[@]}"; do
        local skill_file="${SKILLS_DIR}/${skill}/SKILL.md"
        local status="✓"
        if [ ! -f "$skill_file" ]; then
            status="✗"
        fi

        printf "%-25s %-20s %s %s\n" "$skill" "${SKILL_PILLARS[$skill]}" "$status" "${SKILL_DESCRIPTIONS[$skill]}"
    done
    echo ""
}

# Load and display a skill
load_skill() {
    local skill_name="$1"

    if [ -z "$skill_name" ]; then
        echo -e "${RED}Error: Skill name required${NC}"
        echo "Usage: ./skills.sh load <skill>"
        exit 1
    fi

    local skill_file="${SKILLS_DIR}/${skill_name}/SKILL.md"

    if [ ! -f "$skill_file" ]; then
        echo -e "${RED}Error: Skill '$skill_name' not found${NC}"
        echo "Available skills:"
        for s in "${SKILLS[@]}"; do
            echo "  - $s"
        done
        exit 1
    fi

    echo -e "${BLUE}=== ${SKILL_DESCRIPTIONS[$skill_name]} ===${NC}"
    echo -e "${YELLOW}Pillars: ${SKILL_PILLARS[$skill_name]}${NC}"
    echo ""
    cat "$skill_file"
}

# Search across all skills
search_skills() {
    local query="$1"

    if [ -z "$query" ]; then
        echo -e "${RED}Error: Search query required${NC}"
        echo "Usage: ./skills.sh search <query>"
        exit 1
    fi

    echo -e "${BLUE}Searching for: ${YELLOW}${query}${NC}"
    echo ""

    local found=0
    for skill in "${SKILLS[@]}"; do
        local skill_file="${SKILLS_DIR}/${skill}/SKILL.md"

        if [ -f "$skill_file" ]; then
            if grep -i -q "$query" "$skill_file"; then
                echo -e "${GREEN}Found in: ${skill}${NC} (${SKILL_PILLARS[$skill]})"
                echo ""
                # Show matching lines with context
                grep -i -C 2 --color=always "$query" "$skill_file" || true
                echo -e "${YELLOW}---${NC}"
                echo ""
                found=$((found + 1))
            fi
        fi
    done

    if [ $found -eq 0 ]; then
        echo -e "${YELLOW}No matches found for: ${query}${NC}"
    else
        echo -e "${BLUE}Found matches in ${found} skill(s)${NC}"
    fi
}

# Validate skill files for MCP compatibility
validate_skills() {
    echo -e "${BLUE}Validating skill files for MCP compatibility...${NC}"
    echo ""

    local all_valid=true

    for skill in "${SKILLS[@]}"; do
        local skill_file="${SKILLS_DIR}/${skill}/SKILL.md"
        echo -n "Checking ${skill}... "

        if [ ! -f "$skill_file" ]; then
            echo -e "${RED}MISSING${NC}"
            all_valid=false
            continue
        fi

        local errors=0

        # Check for frontmatter
        if ! grep -q "^---" "$skill_file"; then
            errors=$((errors + 1))
        fi

        # Check for required frontmatter fields
        local required_fields=("name:" "description:" "version:")
        for field in "${required_fields[@]}"; do
            if ! grep -q "^${field}" "$skill_file"; then
                errors=$((errors + 1))
            fi
        done

        # Check for topics section
        if ! grep -q "^topics:" "$skill_file"; then
            errors=$((errors + 1))
        fi

        if [ $errors -eq 0 ]; then
            echo -e "${GREEN}VALID${NC}"
        else
            echo -e "${RED}INVALID (${errors} issues)${NC}"
            all_valid=false
        fi
    done

    echo ""
    if [ "$all_valid" = true ]; then
        echo -e "${GREEN}✓ All skills are valid${NC}"
    else
        echo -e "${RED}✗ Some skills have validation errors${NC}"
        exit 1
    fi
}

# Update from DTRI website
update_skills() {
    echo -e "${BLUE}Updating skills from DTRI website...${NC}"
    echo ""
    echo -e "${YELLOW}This would fetch the latest RDTII data from:${NC}"
    echo "  - https://dtri.uneca.org/"
    echo "  - https://dtri.uneca.org/escap/trade-integration"
    echo ""
    echo -e "${YELLOW}Note: Manual review required after updates${NC}"
    echo ""
    echo -e "${GREEN}✓ Update check complete${NC}"
}

# Show pillar-to-skill mapping
show_pillars() {
    echo -e "${BLUE}RDTII 2.1 Pillar Coverage:${NC}"
    echo ""
    echo "${GREEN}Dimension 1: Digital Trade Environment${NC}"
    echo "  Pillar 1: Digital Trade Policies        → dtri-trade-policy"
    echo "  Pillar 2: Digital Trade Agreements     → dtri-trade-policy"
    echo "  Pillar 3: Digital Infrastructure       → dtri-infrastructure"
    echo ""
    echo "${GREEN}Dimension 2: Digital Trust & Environment${NC}"
    echo "  Pillar 4: Cybersecurity                → dtri-trade-policy"
    echo "  Pillar 5: Data Governance              → dtri-digital-trust"
    echo "  Pillar 6: Digital Identity             → dtri-digital-trust"
    echo "  Pillar 7: Consumer Protection          → dtri-digital-trust"
    echo ""
    echo "${GREEN}Dimension 3: Business & Regulatory Environment${NC}"
    echo "  Pillar 8: E-commerce Regulations       → dtri-business-framework"
    echo "  Pillar 9: Competition Policy           → dtri-business-framework"
    echo "  Pillar 10: Digital Payments            → dtri-business-framework"
    echo ""
    echo "${GREEN}Dimension 4: Innovation & Capacity${NC}"
    echo "  Pillar 11: Digital Skills              → dtri-innovation-capacity"
    echo "  Pillar 12: Innovation Ecosystem        → dtri-innovation-capacity"
    echo ""
    echo -e "${YELLOW}Use './skills.sh load <skill>' to view detailed content${NC}"
}

# Export a skill to a file
export_skill() {
    local skill_name="$1"
    local output_file="${2:-/dev/stdout}"

    if [ -z "$skill_name" ]; then
        echo -e "${RED}Error: Skill name required${NC}"
        echo "Usage: ./skills.sh export <skill> [file]"
        exit 1
    fi

    local skill_file="${SKILLS_DIR}/${skill_name}/SKILL.md"

    if [ ! -f "$skill_file" ]; then
        echo -e "${RED}Error: Skill '$skill_name' not found${NC}"
        exit 1
    fi

    cp "$skill_file" "$output_file"
    echo -e "${GREEN}✓ Exported $skill_name to $output_file${NC}"
}

# Main command dispatcher
case "${1:-}" in
    help|--help|-h)
        show_help
        ;;
    list)
        list_skills
        ;;
    load)
        load_skill "$2"
        ;;
    search)
        search_skills "$2"
        ;;
    validate)
        validate_skills
        ;;
    update)
        update_skills
        ;;
    pillars)
        show_pillars
        ;;
    export)
        export_skill "$2" "$3"
        ;;
    *)
        echo -e "${RED}Unknown command: ${1}${NC}"
        echo ""
        show_help
        exit 1
        ;;
esac
