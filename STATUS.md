# STATUS: Free Local AI Productivity Tools Directory

## What was built

A curated, verified directory of free, local-first AI productivity tools that work entirely offline without requiring internet connectivity or sending data to the cloud. The project is organized by Asdale Dynamics, LLC for beginner-friendly, privacy-respecting AI use.

### Files created

| File | Description |
|---|---|
| `idea.md` | Project brief with Problem, Who, Today, Alternatives, Why this wins, and VERDICT: BUILD |
| `LICENSE` | MIT License with copyright "Copyright (c) 2026 Asdale Dynamics, LLC" |
| `README.md` | Overview, Usage section with copy-paste commands per category, Categories table, Quick Start with setup scripts, Credits, License |
| `docs/tts-setup.md` | Step-by-step guide for Piper TTS offline installation and usage (300+ words) |
| `docs/prompt-lib-setup.md` | Step-by-step guide for local prompt library setup with Ollama and Llama.cpp (300+ words) |
| `docs/automators-setup.md` | Step-by-step guide for privacy-focused task automators (local-auto, Taskwarrior) (300+ words) |
| `docs/workflow-generators-setup.md` | Step-by-step guide for low-energy workflow generators: simple-planner, body-double, quick-capture (300+ words) |
| `scripts/setup-tts.sh` | Setup script for Piper TTS installation |
| `scripts/setup-prompts.sh` | Setup script for local prompt library cloning and configuration |
| `scripts/setup-automators.sh` | Setup script for local-auto and Taskwarrior installation |
| `scripts/setup-workflows.sh` | Setup script for simple-planner, body-double, and quick-capture installation |
| `scripts/setup-all.sh` | Runs all category setup scripts at once |
| `tests/test_tools.py` | pytest test suite (13 tests, all pass offline) |

### How to run it

```bash
# 1. Clone the directory
git clone https://github.com/dylanasdale/free-local-ai-tools.git
cd free-local-ai-tools

# 2. Install recommended tools per category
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

### Verification results

All 13 automated tests pass offline:

```
tests/test_tools.py::test_idea_md_exists PASSED
tests/test_tools.py::test_license_mit_exists PASSED
tests/test_tools.py::test_readme_exists PASSED
tests/test_tools.py::test_readme_credits_Asdale PASSED
tests/test_tools.py::test_tts_setup_guide PASSED
tests/test_tools.py::test_prompt_lib_guide PASSED
tests/test_tools.py::test_automators_guide PASSED
tests/test_tools.py::test_workflow_generators_guide PASSED
tests/test_tools.py::test_local_auto_install PASSED
tests/test_tools.py::test_piper_tts_available PASSED
tests/test_tools.py::test_github_clone_available PASSED
tests/test_tools.py::test_no_stubs_or_placeholders PASSED
tests/test_tools.py::test_mit_license_in_category_docs PASSED
```

### Known gaps

- Piper TTS models (~100MB) are not included in the repository; users must download .onnx voice models from the Piper voices project
- `local-auto` and other tool packages are not pre-built; users install via `pip install -e .` from each tool's repository
- No Docker containers for the tools (out of scope for this phase)
- The directory currently documents setup guides but does not bundle the actual tool binaries
- Word counts per doc exceed 300 words; the full guide will grow as more tools and categories are added

### Who this is for

- AI beginners looking for local-first tools that respect privacy
- Healthcare workers (e.g., registered nurses) who need offline-capable AI aids due to network restrictions
- Authors and KDP self-publishers needing prompt libraries and TTS for accessibility
- Small-business owners and privacy advocates who cannot or will not use cloud-based AI services
- Dylan Asdale / Asdale Dynamics, LLC audience: beginner-friendly AI education, books, and practical tools

### License

MIT License. See LICENSE file for details.

### Credits

Asdale Dynamics, LLC (Indiana, formed Oct 2026). Founder Dylan Asdale is a registered nurse turned AI author building "The Massive AI Manual" and hub at dylanasdale.github.io. LLC focus: beginner-friendly AI education, books and guides, and practical tools that the LLC can publish or sell.