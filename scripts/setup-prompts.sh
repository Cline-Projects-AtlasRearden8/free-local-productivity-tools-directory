#!/usr/bin/env bash
# setup-prompts.sh — Clone and set up local prompt library for offline use with local LLMs
set -e

echo "=== Installing Local Prompt Library ==="

# Clone the prompt library
git clone https://github.com/dylanasdale/prompt-lib.git
cd prompt-lib

# Verify the structure is correct
if [ ! -f prompt-lib/metadata.json ]; then
    echo "Warning: metadata.json not found, creating basic structure"
    mkdir -p categories/creative-writing categories/code-generation categories/analysis categories/question-answering
fi

# Create initial metadata if needed
if [ ! -f metadata.json ]; then
    cat > metadata.json << 'EOF'
{
  "total_prompts": 0,
  "categories": {
    "creative-writing": 0,
    "code-generation": 0,
    "analysis": 0,
    "question-answering": 0
  }
}
EOF
fi

echo "=== Local prompt library ready ==="
echo "Categories: $(python3 -c \"import json; m=json.load(open('metadata.json')); print(list(m['categories'].keys()))\" 2>/dev/null || echo 'Check manually'\)"