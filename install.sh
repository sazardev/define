#!/usr/bin/env bash
#
# Define - Installation Script
# https://github.com/sazardev/define
#
# Installs the define command and its dependencies
#

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "${BOLD}${CYAN}"
echo "╔════════════════════════════════════════════════════════════╗"
echo "║           📚 DEFINE - Installation Script                  ║"
echo "║         Advanced Offline Dictionary CLI                    ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

# Detect package manager
detect_package_manager() {
    if command -v pacman &>/dev/null; then
        echo "pacman"
    elif command -v apt &>/dev/null; then
        echo "apt"
    elif command -v dnf &>/dev/null; then
        echo "dnf"
    elif command -v zypper &>/dev/null; then
        echo "zypper"
    else
        echo "unknown"
    fi
}

# Check if running as root
check_sudo() {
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
}

# Install dependencies based on package manager
install_dependencies() {
    local pkg_manager=$(detect_package_manager)
    
    echo -e "${BLUE}→ Detected package manager: ${BOLD}$pkg_manager${NC}"
    echo ""
    
    case "$pkg_manager" in
        pacman)
            echo -e "${YELLOW}Installing dependencies with pacman...${NC}"
            
            # Check for AUR helper
            if command -v yay &>/dev/null; then
                AUR_HELPER="yay"
            elif command -v paru &>/dev/null; then
                AUR_HELPER="paru"
            else
                AUR_HELPER=""
            fi
            
            # Install official packages
            $SUDO pacman -S --needed --noconfirm \
                aspell aspell-en \
                hunspell hunspell-en_us \
                2>/dev/null || true
            
            # Install WordNet from AUR
            if [[ -n "$AUR_HELPER" ]]; then
                echo -e "${YELLOW}Installing WordNet from AUR...${NC}"
                $AUR_HELPER -S --needed --noconfirm wordnet-common wordnet-cli 2>/dev/null || {
                    echo -e "${YELLOW}Trying alternative WordNet package...${NC}"
                    $AUR_HELPER -S --needed --noconfirm wordnet 2>/dev/null || true
                }
            else
                echo -e "${YELLOW}Warning: No AUR helper found. Please install wordnet manually:${NC}"
                echo -e "  ${CYAN}yay -S wordnet-common wordnet-cli${NC}"
            fi
            
            # Optional: Spanish support
            echo ""
            read -p "Install Spanish language support? [y/N] " -n 1 -r
            echo
            if [[ $REPLY =~ ^[Yy]$ ]]; then
                $SUDO pacman -S --needed --noconfirm aspell-es hunspell-es_any 2>/dev/null || true
            fi
            ;;
            
        apt)
            echo -e "${YELLOW}Installing dependencies with apt...${NC}"
            $SUDO apt update
            $SUDO apt install -y \
                wordnet wordnet-base wordnet-sense-index \
                aspell aspell-en \
                hunspell hunspell-en-us
            
            # Optional: Spanish support
            echo ""
            read -p "Install Spanish language support? [y/N] " -n 1 -r
            echo
            if [[ $REPLY =~ ^[Yy]$ ]]; then
                $SUDO apt install -y aspell-es hunspell-es
            fi
            ;;
            
        dnf)
            echo -e "${YELLOW}Installing dependencies with dnf...${NC}"
            $SUDO dnf install -y \
                wordnet \
                aspell aspell-en \
                hunspell hunspell-en-US
            
            # Optional: Spanish support
            echo ""
            read -p "Install Spanish language support? [y/N] " -n 1 -r
            echo
            if [[ $REPLY =~ ^[Yy]$ ]]; then
                $SUDO dnf install -y aspell-es hunspell-es
            fi
            ;;
            
        zypper)
            echo -e "${YELLOW}Installing dependencies with zypper...${NC}"
            $SUDO zypper install -y \
                wordnet \
                aspell aspell-en \
                hunspell hunspell-en_US
            ;;
            
        *)
            echo -e "${RED}Unsupported package manager.${NC}"
            echo -e "Please install the following packages manually:"
            echo -e "  - wordnet (or wordnet-common + wordnet-progs)"
            echo -e "  - aspell + aspell-en"
            echo -e "  - hunspell + hunspell-en_us"
            echo ""
            read -p "Continue with script installation anyway? [y/N] " -n 1 -r
            echo
            if [[ ! $REPLY =~ ^[Yy]$ ]]; then
                exit 1
            fi
            ;;
    esac
}

# Install the define script
install_script() {
    echo ""
    echo -e "${BLUE}→ Installing define command...${NC}"
    
    # Check if bin/define exists in repo
    if [[ -f "$SCRIPT_DIR/bin/define" ]]; then
        $SUDO cp "$SCRIPT_DIR/bin/define" /usr/local/bin/define
    elif [[ -f "$SCRIPT_DIR/define" ]]; then
        $SUDO cp "$SCRIPT_DIR/define" /usr/local/bin/define
    else
        echo -e "${RED}Error: define script not found in repository.${NC}"
        exit 1
    fi
    
    $SUDO chmod +x /usr/local/bin/define
    
    echo -e "${GREEN}✓ Installed to /usr/local/bin/define${NC}"
}

# Verify installation
verify_installation() {
    echo ""
    echo -e "${BLUE}→ Verifying installation...${NC}"
    echo ""
    
    local all_ok=true
    
    # Check define command
    if command -v define &>/dev/null; then
        echo -e "${GREEN}✓${NC} define command installed"
    else
        echo -e "${RED}✗${NC} define command not found"
        all_ok=false
    fi
    
    # Check WordNet
    if command -v wn &>/dev/null; then
        echo -e "${GREEN}✓${NC} WordNet (wn) installed"
    else
        echo -e "${RED}✗${NC} WordNet (wn) not found"
        all_ok=false
    fi
    
    # Check aspell
    if command -v aspell &>/dev/null; then
        echo -e "${GREEN}✓${NC} aspell installed"
    else
        echo -e "${YELLOW}⚠${NC} aspell not found (optional)"
    fi
    
    # Check hunspell
    if command -v hunspell &>/dev/null; then
        echo -e "${GREEN}✓${NC} hunspell installed"
    else
        echo -e "${YELLOW}⚠${NC} hunspell not found (optional)"
    fi
    
    # Check WordNet data
    if [[ -d "/usr/share/wordnet" ]]; then
        local size=$(du -sh /usr/share/wordnet 2>/dev/null | cut -f1)
        echo -e "${GREEN}✓${NC} WordNet database found ($size)"
    else
        echo -e "${RED}✗${NC} WordNet database not found"
        all_ok=false
    fi
    
    echo ""
    
    if $all_ok; then
        echo -e "${GREEN}${BOLD}Installation successful!${NC}"
        echo ""
        echo -e "Try it out:"
        echo -e "  ${CYAN}define love${NC}        - Quick definition"
        echo -e "  ${CYAN}define -s happy${NC}    - Synonyms"
        echo -e "  ${CYAN}define -f word${NC}     - Full analysis"
        echo -e "  ${CYAN}define --help${NC}      - All options"
    else
        echo -e "${YELLOW}${BOLD}Installation completed with warnings.${NC}"
        echo -e "Some features may not work until missing dependencies are installed."
    fi
}

# Main
main() {
    check_sudo
    
    echo -e "${BOLD}Step 1/3: Installing dependencies${NC}"
    echo ""
    install_dependencies
    
    echo ""
    echo -e "${BOLD}Step 2/3: Installing define command${NC}"
    install_script
    
    echo ""
    echo -e "${BOLD}Step 3/3: Verification${NC}"
    verify_installation
    
    echo ""
    echo -e "${DIM}────────────────────────────────────────────────────────────${NC}"
    echo -e "${BOLD}Thank you for installing Define!${NC}"
    echo -e "Report issues: ${CYAN}https://github.com/sazardev/define/issues${NC}"
    echo ""
}

main "$@"
