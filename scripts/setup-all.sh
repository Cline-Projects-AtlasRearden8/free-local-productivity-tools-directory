#!/usr/bin/env bash
# setup-all.sh — Install all recommended tools from the Free Local AI Productivity Tools Directory
set -e

echo "=== Free Local AI Productivity Tools Directory — Setup All ==="

echo "🔧 TTS (Reading Assistance)"
bash scripts/setup-tts.sh

echo "📚 Local Prompt Libraries"
bash scripts/setup-prompts.sh

echo "🛠️ Privacy-Focused Task Automators"
bash scripts/setup-automators.sh

echo "⚡ Low-Energy Workflow Generators"
bash scripts/setup-workflows.sh

echo ""
echo "=== All setup complete! ==="
echo "Run 'python3 -m pytest tests/' to verify everything works."