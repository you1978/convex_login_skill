#!/bin/bash

# Convex Authentication Skills Deployment Script
# This script deploys skills to a target project

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo -e "${GREEN}Convex Authentication Skills Deployment${NC}"
echo "========================================"
echo ""

# Check if target directory is provided
if [ -z "$1" ]; then
    echo -e "${RED}Error: Target project directory not specified${NC}"
    echo ""
    echo "Usage: ./deploy.sh /path/to/target-project"
    echo ""
    echo "Examples:"
    echo "  ./deploy.sh ~/projects/my-app"
    echo "  ./deploy.sh /Users/username/workspace/convex-project"
    echo ""
    exit 1
fi

TARGET_DIR="$1"

# Verify target directory exists
if [ ! -d "$TARGET_DIR" ]; then
    echo -e "${RED}Error: Target directory does not exist: $TARGET_DIR${NC}"
    exit 1
fi

# Create .claude/commands directory in target
COMMANDS_DIR="$TARGET_DIR/.claude/commands"
mkdir -p "$COMMANDS_DIR"

echo -e "${YELLOW}Target:${NC} $TARGET_DIR"
echo -e "${YELLOW}Commands Directory:${NC} $COMMANDS_DIR"
echo ""

# Copy skill files
echo "Copying skill files..."
cp "$SCRIPT_DIR/setup-google-auth.md" "$COMMANDS_DIR/"
cp "$SCRIPT_DIR/add-auth-provider.md" "$COMMANDS_DIR/"
cp "$SCRIPT_DIR/debug-auth.md" "$COMMANDS_DIR/"

# Verify files were copied
if [ -f "$COMMANDS_DIR/setup-google-auth.md" ] && \
   [ -f "$COMMANDS_DIR/add-auth-provider.md" ] && \
   [ -f "$COMMANDS_DIR/debug-auth.md" ]; then
    echo -e "${GREEN}✓ Successfully copied all skill files${NC}"
else
    echo -e "${RED}✗ Failed to copy some skill files${NC}"
    exit 1
fi

echo ""
echo "Deployed skills:"
echo "  - setup-google-auth.md"
echo "  - add-auth-provider.md"
echo "  - debug-auth.md"
echo ""

# List deployed files
echo "Files in $COMMANDS_DIR:"
ls -lh "$COMMANDS_DIR"
echo ""

echo -e "${GREEN}Deployment complete!${NC}"
echo ""
echo "Usage:"
echo "  In Claude Code, navigate to: $TARGET_DIR"
echo "  Then invoke skills:"
echo "    /setup-google-auth"
echo "    /add-auth-provider"
echo "    /debug-auth"
echo ""
