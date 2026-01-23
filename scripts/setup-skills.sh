#!/bin/bash

# Setup script for linking devkit-copilot skills to Obsidian vault
# Run this after cloning repos on a new machine

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "=========================================="
echo "DevKit-Copilot Skills Setup"
echo "=========================================="

# Determine this script's directory and prefer repository root for .env
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
REPO_ENV="$REPO_ROOT/.env"
SCRIPT_ENV="$SCRIPT_DIR/.env"
ENVFILE=""

if [ -f "$REPO_ENV" ]; then
    ENVFILE="$REPO_ENV"
    echo -e "${GREEN}Loading environment from repo root: $ENVFILE${NC}"
elif [ -f "$SCRIPT_ENV" ]; then
    ENVFILE="$SCRIPT_ENV"
    echo -e "${GREEN}Loading environment from script dir: $ENVFILE${NC}"
else
    echo -e "${YELLOW}.env not found in repo root or script dir — falling back to environment or defaults${NC}"
fi

if [ -n "$ENVFILE" ]; then
    set -o allexport
    # shellcheck disable=SC1090
    . "$ENVFILE"
    set +o allexport
fi

# Provide defaults if variables still unset
if [ -z "$DEVKIT_COPILOT_PATH" ]; then
    DEVKIT_COPILOT_PATH="$HOME/Code/CGB/devkit-copilot"
    echo -e "${YELLOW}DEVKIT_COPILOT_PATH not set, using default: $DEVKIT_COPILOT_PATH${NC}"
fi

if [ -z "$UML_VAULT_PATH" ]; then
    UML_VAULT_PATH="$HOME/Code/UML/UML-Developer-Vault"
    echo -e "${YELLOW}UML_VAULT_PATH not set, using default: $UML_VAULT_PATH${NC}"
fi

# Create a helpful .env.example at the repo root if it doesn't exist
EXAMPLE="$REPO_ROOT/.env.example"
if [ ! -f "$EXAMPLE" ]; then
    cat > "$EXAMPLE" <<EOF
# Copy this file to .env and edit the paths to match your machine
DEVKIT_COPILOT_PATH=$HOME/Code/CGB/devkit-copilot
UML_VAULT_PATH=$HOME/Code/UML/UML-Developer-Vault
EOF
    echo -e "${GREEN}Created .env.example at $EXAMPLE${NC}"
fi

# Verify paths exist
if [ ! -d "$DEVKIT_COPILOT_PATH" ]; then
    echo -e "${RED}Error: DEVKIT_COPILOT_PATH does not exist: $DEVKIT_COPILOT_PATH${NC}"
    exit 1
fi

if [ ! -d "$UML_VAULT_PATH" ]; then
    echo -e "${RED}Error: UML_VAULT_PATH does not exist: $UML_VAULT_PATH${NC}"
    exit 1
fi

echo ""
echo "Source: $DEVKIT_COPILOT_PATH/skills"
echo "Target: $UML_VAULT_PATH/60-AIKnowledge/Skills"
echo ""

# Create Skills directory if it doesn't exist
SKILLS_TARGET="$UML_VAULT_PATH/60-AIKnowledge/Skills"
mkdir -p "$SKILLS_TARGET"

# Skills to link
SKILLS=(
    "obsidian-note-generator"
    # Add more skills here as needed
)

# Create symlinks
for skill in "${SKILLS[@]}"; do
    SOURCE="$DEVKIT_COPILOT_PATH/skills/$skill"
    TARGET="$SKILLS_TARGET/$skill"
    
    if [ ! -d "$SOURCE" ]; then
        echo -e "${YELLOW}Warning: Skill not found: $SOURCE${NC}"
        continue
    fi
    
    # Remove existing symlink or directory
    if [ -L "$TARGET" ]; then
        echo "Removing existing symlink: $TARGET"
        rm "$TARGET"
    elif [ -d "$TARGET" ]; then
        echo -e "${YELLOW}Warning: $TARGET is a directory, skipping (backup and remove manually if needed)${NC}"
        continue
    fi
    
    # Create symlink
    ln -s "$SOURCE" "$TARGET"
    echo -e "${GREEN}✓ Linked: $skill${NC}"
done

echo ""
echo "=========================================="
echo -e "${GREEN}Setup complete!${NC}"
echo "=========================================="
echo ""
echo "To verify, run:"
echo "  ls -la $SKILLS_TARGET"
