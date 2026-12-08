# Free Local AI Productivity Tools Directory

**Asdale Dynamics, LLC** — beginner-friendly AI education, books, and practical tools.

---

## About

This directory is a curated, verified list of free, local-first AI productivity tools that work **entirely offline** without requiring internet connectivity or sending data to the cloud. Tools are categorized by use case and include step-by-step setup guides.

Built for: AI beginners, privacy advocates, healthcare workers, authors, small-business owners, and anyone who needs reliable AI tools that respect privacy and work without an internet connection.

---

## Usage

Copy-paste these commands to get started with the recommended tools per category:

### TTS for Reading Assistance

```bash
# Install Piper TTS (offline text-to-speech)
bash scripts/setup-tts.sh
```

### Local Prompt Libraries

```bash
# Clone and set up a local prompt library for use with local LLMs (Ollama, Llama.cpp, GPT4All)
bash scripts/setup-prompts.sh
```

### Privacy-Focused Task Automators

```bash
# Install local-auto and Taskwarrior for offline task automation
bash scripts/setup-automators.sh
```

### Low-Energy Workflow Generators

```bash
# Install simple-planner, body-double, and quick-capture for low-energy productivity
bash scripts/setup-workflows.sh
```

---

## Categories

| Category | Description | Example Tools |
|---|---|---|
| **TTS & Reading Assistance** | Text-to-speech engines and reading helpers that work entirely offline | Piper, eSpeak, Festival |
| **Local Prompt Libraries** | Curated prompt collections usable with local LLMs | dylanasdale/prompt-lib, local-prompt-collection |
| **Privacy-Focused Task Automators** | Workflow automation tools that keep data on-device | local-auto, Taskwarrior, shell-based automators |
| **Low-Energy Workflow Generators** | Minimal-resource productivity generators for ADHD and energy-sensitive users | simple-planner, body-double, quick-capture |

---

## Quick Start

```bash
# Clone the directory
git clone https://github.com/dylanasdale/free-local-ai-tools.git
cd free-local-ai-tools

# Install recommended tools per category
# TTS (reading assistance)
bash scripts/setup-tts.sh

# Local prompt libraries
bash scripts/setup-prompts.sh

# Privacy-focused task automators
bash scripts/setup-automators.sh

# Low-energy workflow generators
bash scripts/setup-workflows.sh

# Or run all setup steps at once
bash scripts/setup-all.sh

# Verify all tests pass
python3 -m pytest tests/ -v
```

---

## Credits

This directory is a project of **Asdale Dynamics, LLC** (Indiana, formed Oct 2026). Founder Dylan Asdale is a registered nurse turned AI author building "The Massive AI Manual" and hub at dylanasdale.github.io. LLC focus: beginner-friendly AI education, books and guides, and practical tools that the LLC can publish or sell.

---

## License

MIT License. See LICENSE file for details.