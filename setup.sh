#!/data/data/com.termux/files/usr/bin/bash

# ============================================================================
# GemCLI_V1.0 - Symbiotic AI CLI Setup Script for Termux
# ============================================================================
# This script sets up three AI CLI tools to work together:
# - Gemini CLI (@google/gemini-cli)
# - GitHub Copilot CLI (gh copilot)
# - Claude Code CLI (@anthropic-ai/claude-code)
# ============================================================================

set -e  # Exit on error

# Color codes for terminal output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# ============================================================================
# Helper Functions
# ============================================================================

print_header() {
    echo -e "\n${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo -e "${CYAN}  $1${NC}"
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}\n"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

# ============================================================================
# Main Setup Process
# ============================================================================

print_header "GemCLI_V1.0 - Symbiotic AI CLI Setup"

echo -e "${MAGENTA}This script will set up three AI CLI tools for Termux:${NC}"
echo -e "  ${GREEN}1.${NC} Gemini CLI (Google)"
echo -e "  ${GREEN}2.${NC} GitHub Copilot CLI"
echo -e "  ${GREEN}3.${NC} Claude Code CLI (Anthropic)"
echo ""

# ============================================================================
# Step 1: Update Termux packages
# ============================================================================

print_header "Step 1: Updating Termux packages"
print_info "Running: pkg update && pkg upgrade -y"

if pkg update && pkg upgrade -y; then
    print_success "Termux packages updated successfully"
else
    print_error "Failed to update Termux packages"
    exit 1
fi

# ============================================================================
# Step 2: Install system dependencies
# ============================================================================

print_header "Step 2: Installing system dependencies"
print_info "Installing: git, curl, nodejs, gh"

PACKAGES="git curl nodejs gh"
for package in $PACKAGES; do
    if pkg install -y "$package"; then
        print_success "Installed $package"
    else
        print_error "Failed to install $package"
        exit 1
    fi
done

# ============================================================================
# Step 3: Install AI CLI tools via npm
# ============================================================================

print_header "Step 3: Installing AI CLI tools"

# Install Gemini CLI
print_info "Installing @google/gemini-cli..."
if npm install -g @google/gemini-cli; then
    print_success "Gemini CLI installed"
else
    print_warning "Gemini CLI installation failed (may already be installed)"
fi

# Install Claude Code CLI
print_info "Installing @anthropic-ai/claude-code..."
if npm install -g @anthropic-ai/claude-code; then
    print_success "Claude Code CLI installed"
else
    print_warning "Claude Code CLI installation failed (may already be installed)"
fi

# Install GitHub Copilot CLI extension
print_info "Installing GitHub Copilot CLI extension..."
# Suppress stderr to avoid noise when extension is already installed (idempotent behavior)
if gh extension install github/gh-copilot 2>/dev/null || gh extension upgrade gh-copilot 2>/dev/null; then
    print_success "GitHub Copilot CLI installed/updated"
else
    print_warning "GitHub Copilot CLI installation failed (may already be installed)"
fi

# ============================================================================
# Step 4: Set up shell aliases
# ============================================================================

print_header "Step 4: Setting up shell aliases"

# Detect shell configuration file
SHELL_RC=""
if [ -f "$HOME/.bashrc" ]; then
    SHELL_RC="$HOME/.bashrc"
elif [ -f "$HOME/.zshrc" ]; then
    SHELL_RC="$HOME/.zshrc"
else
    SHELL_RC="$HOME/.bashrc"
    touch "$SHELL_RC"
fi

print_info "Using shell configuration: $SHELL_RC"

# Add aliases if not already present
add_alias() {
    local alias_name="$1"
    local alias_cmd="$2"
    
    if ! grep -q "alias $alias_name=" "$SHELL_RC" 2>/dev/null; then
        echo "alias $alias_name='$alias_cmd'" >> "$SHELL_RC"
        print_success "Added alias: $alias_name"
    else
        print_info "Alias already exists: $alias_name"
    fi
}

# Add convenient aliases
add_alias "gai" "gemini"
add_alias "copilot" "gh copilot"
add_alias "cop" "gh copilot suggest"
add_alias "copex" "gh copilot explain"
# The @anthropic-ai/claude-code package provides the 'claude' command directly
# No need for an alias as 'claude' is the actual command name

# ============================================================================
# Step 5: Set up environment variables
# ============================================================================

print_header "Step 5: Environment variables setup"

if [ ! -f ".env" ]; then
    if [ -f ".env.example" ]; then
        cp .env.example .env
        print_success "Created .env file from .env.example"
        print_warning "Please edit .env and add your API keys!"
    else
        print_info ".env.example not found - skipping environment setup"
    fi
else
    print_info ".env file already exists"
fi

# ============================================================================
# Step 6: GitHub authentication
# ============================================================================

print_header "Step 6: GitHub authentication"

if gh auth status >/dev/null 2>&1; then
    print_success "GitHub CLI is already authenticated"
else
    print_warning "GitHub CLI is not authenticated"
    print_info "Run 'gh auth login' to authenticate with GitHub"
    print_info "This is required for GitHub Copilot CLI to work"
fi

# ============================================================================
# Setup Complete
# ============================================================================

print_header "Setup Complete! 🎉"

echo -e "${GREEN}All AI CLI tools have been installed!${NC}\n"

echo -e "${CYAN}Next steps:${NC}"
echo -e "  ${GREEN}1.${NC} Edit .env and add your API keys:"
echo -e "     ${YELLOW}nano .env${NC}"
echo -e ""
echo -e "  ${GREEN}2.${NC} Authenticate with GitHub (for Copilot):"
echo -e "     ${YELLOW}gh auth login${NC}"
echo -e ""
echo -e "  ${GREEN}3.${NC} Reload your shell configuration:"
echo -e "     ${YELLOW}source $SHELL_RC${NC}"
echo -e ""

echo -e "${CYAN}Available commands:${NC}"
echo -e "  ${GREEN}Gemini CLI:${NC}       gemini (or gai)"
echo -e "  ${GREEN}GitHub Copilot:${NC}   gh copilot (or cop/copex)"
echo -e "  ${GREEN}Claude Code:${NC}      claude"
echo -e ""

echo -e "${MAGENTA}For detailed usage instructions, see README.md${NC}\n"

print_success "Setup script completed successfully!"
