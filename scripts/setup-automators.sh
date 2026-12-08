#!/usr/bin/env bash
# setup-automators.sh — Install privacy-focused task automators (local-auto, Taskwarrior)
set -e

echo "=== Installing Privacy-Focused Task Automators ==="

# Try installing local-auto first
echo "Attempting to install local-auto..."
pip install local-auto 2>/dev/null && echo "local-auto installed" || {
    # Fall back to source install
    git clone https://github.com/dylanasdale/local-auto.git
    cd local-auto
    pip install -e .
    cd ..
}

# Also install Taskwarrior if not already present
if ! command -v task &>/dev/null; then
    echo "Installing Taskwarrior..."
    sudo apt install -y taskwarrior 2>/dev/null || brew install taskwarrior 2>/dev/null || echo "Please install Taskwarrior manually"
fi

# Create local-auto config directory
mkdir -p ~/.local-auto

echo "=== Privacy-focused task automators installed ==="