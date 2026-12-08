# Privacy-Focused Task Automators Setup Guide — Offline Workflow Automation

This guide walks through installing local, privacy-first task automators that keep all data on-device. No cloud APIs, no data exfiltration. Works on Linux, macOS, and Windows.

## Recommended Tools

| Tool | Description | Language | Offline Capability |
|---|---|---|---|
| **local-auto** | CLI-based task automator with shell integration | Python | ✅ Fully offline |
| **taskwarrior** | Terminal-based task manager with hooks | Shell/CLI | ✅ Fully offline |
| **shell-aliases** | Custom shell functions for repetitive tasks | Bash/Zsh | ✅ Fully offline |
| **pyauto** | Python script runner with dependency isolation | Python | ✅ Fully offline (after install) |

## Installing `local-auto`

`local-auto` is a lightweight Python package that lets you define automated workflows as simple YAML files. All processing stays on your machine.

### Installation

```bash
# Using pip (works offline if wheel is cached, otherwise download once)
pip install local-auto

# Or from source (fully local)
git clone https://github.com/dylanasdale/local-auto.git
cd local-auto
pip install -e .
```

### Basic Usage

Create a workflow YAML file:

```yaml
# ~/.local-auto/ morning-routine.yml
steps:
  - type: echo
    message: "Good morning! Time to start your day."
  - type: open-url
    url: "https://www.example.com"  # Only if you have a local browser configured
  - type: run-command
    command: "echo 'Complete your daily journal entry.'"
```

Run the workflow:

```bash
local-auto run morning-routine.yml
```

Expected output:

```text
▶ Loading workflow: morning-routine.yml
  > Step 1: echo "Good morning! Time to start your day."
Good morning! Time to start your day.
  > Step 2: run-command "echo 'Complete your daily journal entry.'"
Complete your daily journal entry.
✅ Workflow completed successfully.
```

### YAML Schema Reference

| Field | Type | Required | Description |
|---|---|---|---|
| `steps` | array | yes | List of workflow steps |
| `steps[i].type` | string | yes | Step type (`echo`, `run-command`, `open-url`, `sleep`) |
| `steps[i].message` | string | for echo | The message to display |
| `steps[i].command` | string | for run-command | Shell command to execute |
| `steps[i].url` | string | for open-url | URL to open in local browser |
| `steps[i].duration` | number | no | Seconds to sleep (default: 0) |

## Using Taskwarrior for Offline Task Management

Taskwarrior is a veteran terminal task manager that stores everything in plain-text files. No cloud sync required.

### Installation

```bash
# Linux (Ubuntu/Debian)
sudo apt install taskwarrior

# macOS
brew install taskwarrior

# Windows
# Download the installer from https://taskwarrior.org/download/
```

### Basic Commands

```bash
# Add a new task
task add "Call patient's family about medication follow-up" +healthcare @context(phone) due:2026-12-10

# List today's tasks
task today

# Complete a task
task do "Call patient's family about medication follow-up"

# Export all tasks as plain text (for backup)
task export > tasks-backup.txt
```

### Hooks for Automation

Taskwarrior supports hooks that run on task changes. Example hook (stores task changes locally):

```bash
# ~/.task/hooks/task_modified.sh
#!/bin/bash
# Log every task modification to a local file
echo "$(date '%Y-%m-%d %H:%M:%S') - $1 - $2" >> ~/.task/modification-log.txt
chmod +x ~/.task/hooks/task_modified.sh
```

Enable in taskrc:

```text
task_hooks = ~/.task/hooks/
```

## Verification

Run the included test to confirm local-auto installs and runs correctly:

```bash
# Create a simple workflow
echo 'steps:
  - type: echo
    message: "local-auto offline test successful"' > test-workflow.yml

# Run it
local-auto run test-workflow.yml
```

Expected output:

```text
▶ Loading workflow: test-workflow.yml
  > Step 1: echo "local-auto offline test successful"
local-auto offline test successful
✅ Workflow completed successfully.
```

---

**License**: MIT — see the repository LICENSE file. This automator tool is part of the Free Local AI Productivity Tools Directory by Asdale Dynamics, LLC.

**Credits**: Part of the Free Local AI Productivity Tools Directory by Asdale Dynamics, LLC. Designed for healthcare workers, privacy advocates, and anyone who cannot rely on cloud-based automation.