#!/usr/bin/env bash
#
# Define - Uninstallation Script
# https://github.com/sazardev/define
#

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

echo -e "${BOLD}${CYAN}"
echo "╔════════════════════════════════════════════════════════════╗"
echo "║           📚 DEFINE - Uninstallation Script                ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

# Check if running as root
if [[ $EUID -ne 0 ]]; then
    if command -v sudo &>/dev/null; then
        SUDO="sudo"
    else
        echo -e "${RED}Error: This script requires root privileges.${NC}"
        exit 1
    fi
else
    SUDO=""
fi

echo -e "${YELLOW}This will remove the define command from your system.${NC}"
echo -e "Dependencies (wordnet, aspell, hunspell) will NOT be removed."
echo ""
read -p "Continue? [y/N] " -n 1 -r
echo

if [[ $REPLY =~ ^[Yy]$ ]]; then
    if [[ -f /usr/local/bin/define ]]; then
        $SUDO rm /usr/local/bin/define
        echo -e "${GREEN}✓ Removed /usr/local/bin/define${NC}"
    else
        echo -e "${YELLOW}define command not found at /usr/local/bin/define${NC}"
    fi
    
    echo ""
    echo -e "${GREEN}Uninstallation complete.${NC}"
    echo ""
    echo -e "To also remove dependencies:"
    echo -e "  ${CYAN}sudo pacman -Rns wordnet-common wordnet-progs aspell hunspell${NC}"
else
    echo -e "${YELLOW}Uninstallation cancelled.${NC}"
fi
