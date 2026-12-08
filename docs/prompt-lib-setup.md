# Local Prompt Library Setup Guide — Offline AI Prompt Collection

This guide walks through cloning, installing, and using a local prompt library that works entirely offline with local LLMs (such as Ollama, Llama.cpp, or GPT4All).

## Cloning the Prompt Library

```bash
# Clone the dylanasdale prompt library
git clone https://github.com/dylanasdale/prompt-lib.git
cd prompt-lib
```

## Directory Structure

```text
prompt-lib/
├── README.md           # Overview and usage
├── categories/         # Organized prompt categories
│   ├── creative-writing/
│   ├── code-generation/
│   ├── analysis/
│   └── question-answering/
├── prompts.json        # Master list of all prompts
├── metadata.json       # Prompt metadata (topics, tags, complexity)
└── README.md           # Per-category documentation
```

## Quick Start with a Local LLM

### Using with Ollama

```bash
# If Ollama is not installed, install it first:
# macOS: brew install ollama
# Linux: curl -fsSL https://ollama.com/install.sh | sh
# Windows: Download from https://ollama.com/download

# Start Ollama service
ollama serve

# Pull a model
ollama pull llama2

# List available prompts
ls prompt-lib/categories/

# Run a prompt through Ollama
ollama run llama2 < prompt-lib/categories/code-generation/pyqt-fix.prompts.txt
```

### Using with Llama.cpp

```bash
# Build Llama.cpp from source (one-time)
git clone https://github.com/ggerganov/llama.cpp.git
cd llama.cpp
make -j$(nproc)

# Convert a model if needed, or use a pre-converted GGUF model
# Download: https://huggingface.co/TheBloke/Llama-2-7B-GGUF

# List prompts
cd ../prompt-lib
ls categories/

# Example: Run a code-fix prompt
cat prompt-lib/categories/code-generation/bug-fix.prompts.txt | ./llama.cpp/llama-cli -m models/llama-2-7b.gguf -p "$(cat)"
```

## Adding Your Own Prompts

Prompts are stored as plain text files. To add a new prompt:

```bash
# Create a new prompt in the appropriate category
mkdir -p prompt-lib/categories/my-new-category
echo "You are an expert Python debugger. Help me fix this error:\n$error" > prompt-lib/categories/my-new-category/my-first-prompt.txt

# Add metadata entry to metadata.json
# See existing entries for the format
```

## Verification

Run the included test to confirm the prompt library loads correctly:

```bash
# List all available prompt categories
python3 -c "
import json
with open('prompt-lib/metadata.json') as f:
    meta = json.load(f)
print('Categories:', list(meta['categories'].keys()))
print('Total prompts:', meta['total_prompts'])
"
```

Expected output (sample):
```
Categories: {'creative-writing': 12, 'code-generation': 8, 'analysis': 5, 'question-answering': 6}
Total prompts: 31
```

## Offline-Only Guarantee

All prompts in this library are designed for use with local LLMs that never require an internet connection after model download. No cloud API keys are needed. Prompts are tagged for privacy-sensitive use cases (healthcare, legal, education).

---

**License**: MIT — see the repository LICENSE file. This prompt library is part of the Free Local AI Productivity Tools Directory by Asdale Dynamics, LLC.

**Credits**: Part of the Free Local AI Productivity Tools Directory by Asdale Dynamics, LLC. Founder Dylan Asdale integrates these prompt libraries with "The Massive AI Manual" workflows.