#!/bin/bash

# Context Optimizer - One-line installer
# https://github.com/reallygood83/context-optimizer

set -e

SKILL_URL="https://raw.githubusercontent.com/reallygood83/context-optimizer/main/context-optimizer.md"
INSTALL_DIR="$HOME/.claude/commands"
SKILL_FILE="$INSTALL_DIR/context-optimizer.md"

echo "🎯 Context Optimizer Installer"
echo "================================"
echo ""

# Create directory if not exists
if [ ! -d "$INSTALL_DIR" ]; then
    echo "📁 Creating directory: $INSTALL_DIR"
    mkdir -p "$INSTALL_DIR"
fi

# Download skill file
echo "⬇️  Downloading context-optimizer.md..."
curl -fsSL "$SKILL_URL" -o "$SKILL_FILE"

# Verify installation
if [ -f "$SKILL_FILE" ]; then
    echo ""
    echo "✅ Installation complete!"
    echo ""
    echo "📍 Installed to: $SKILL_FILE"
    echo ""
    echo "🚀 Usage:"
    echo "   1. Restart Claude Code (start a new session)"
    echo "   2. Run: context-optimizer:"
    echo ""
    echo "🎉 Enjoy optimizing your context!"
else
    echo "❌ Installation failed. Please try again."
    exit 1
fi
