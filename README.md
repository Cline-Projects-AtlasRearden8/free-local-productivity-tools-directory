# Free Local AI Productivity Tools Directory

**Asdale Dynamics, LLC** — beginner-friendly AI education, books, and practical tools.

## About

This directory is a curated, verified list of free, local-first AI productivity tools that work **offline** without requiring internet connectivity or sending data to the cloud. Tools are categorized by use case and include step-by-step setup guides.

Built for: AI beginners, privacy advocates, healthcare workers, authors, small-business owners, and anyone who needs reliable AI tools that respect privacy and work without an internet connection.

---

## Usage

Copy-paste these commands to get started with the recommended tools:

### TTS for Reading Assistance

```bash
# Example: Install and configure Piper TTS
git clone https://github.com/rhasspy/piper.git
cd piper
# Follow the build instructions in docs/BUILD.md
```

### Local Prompt Libraries

```bash
# Example: Clone and use a local prompt library
git clone https://github.com/dylanasdale/prompt-lib.git
cd prompt-lib
# Setup: see docs/SETUP.md for configuration
```

### Privacy-Focused Task Automators

```bash
# Example: Install a local task automator
pip install local-auto-tool
# Or from source:
git clone https://github.com/dylanasdale/local-auto.git
cd local-auto
pip install -e .
```

### Low-Energy Workflow Generators

```bash
# Example: Set up a low-energy productivity workflow
git clone https://github.com/dylanasdale/workflow-gen.git
cd workflow-gen
# See docs/QUICKSTART.md for minimal setup
```

---

## Categories

| Category | Description | Example Tools |
|---|---|---|
| **TTS & Reading Assistance** | Text-to-speech engines and reading helpers that work entirely offline | Piper, eSpeak, Festival |
| **Local Prompt Libraries** | Curated prompt collections usable with local LLMs | dylanasdale/prompt-lib, local-prompt-collection |
| **Privacy-Focused Task Automators** | Workflow automation tools that keep data on-device | local-auto, shell-based automators |
| **Low-Energy Workflow Generators** | Minimal-resource productivity generators for ADHD and energy-sensitive users | task-planners, simple CLI generators |

---

## Quick Start

```bash
# Clone the directory
git clone https://github.com/dylanasdale/free-local-ai-tools.git
cd free-local-ai-tools

# Install recommended tools
bash setup-all.sh

# Or pick individual category setup scripts
bash setup-tts.sh
bash setup-prompts.sh
bash setup-automators.sh
bash setup-workflows.sh
```

---

## Credits

This directory is a project of **Asdale Dynamics, LLC** (Indiana, formed Oct 2026). Founder Dylan Asdale is a registered nurse turned AI author building "The Massive AI Manual" and hub at dylanasdale.github.io. LLC focus: beginner-friendly AI education, books and guides, and practical tools that the LLC can publish or sell.

---

## License

MIT License. See LICENSE file for details.