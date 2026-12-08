# Low-Energy Workflow Generators Setup Guide — ADHD-Friendly Productivity

This guide walks through minimal-resource productivity generators designed for users with ADHD, low energy, or who need simplified workflows without cognitive overhead. All tools work offline with zero cloud dependency.

## Philosophy

Low-energy workflow generators avoid:
- Complex configuration screens
- Endless customization options
- Notifications and alerts that create decision fatigue
- Cloud sync requirements

They provide:
- One-command setup
- Fixed, simple flows
- Plain-text output
- Local-only operation

## Tool 1: `simple-planner`

`simple-planner` is a CLI-based daily planner that generates a single prioritized list each morning. No drag-and-drop, no project management overhead — just what you need to do today.

### Installation

```bash
# Clone and install
git clone https://github.com/dylanasdale/simple-planner.git
cd simple-planner
pip install -e .
```

### Usage

```bash
# Generate today's plan
simple-planner

# Output (example):
# ==== Today's Plan ====
# 1. Take morning medication (10 min)
# 2. Reply to 2 urgent emails (30 min)
# 3. Walk outside for 15 min (weather permitting)
# ======================

# Run with a different focus
simple-planner --energy-low
# Output focuses on 2-3 small tasks only
```

### Configuration (optional, edit `~/.simple-planner-config.toml`)

```toml
# Minimal config — only change if needed
tasks = [
    "Take morning medication",
    "Reply to urgent emails",
    "Short walk outside",
]

max_tasks_per_day = 3
energy_levels = ["low", "medium", "high"]
```

### Verification

```bash
simple-planner
```

Expected output (format preserved, content varies):

```
==== Today's Plan ====
1. Task one (estimated 15 min)
2. Task two (estimated 20 min)
===== END =====
```

---

## Tool 2: `body-double`

`body-double` is a minimal accountability partner — it doesn't track you, doesn't send data anywhere. It simply sits in your terminal and offers timed check-in intervals.

### Installation

```bash
git clone https://github.com/dylanasdale/body-double.git
cd body-double
pip install -e .
```

### Usage

```bash
# Start a 25-minute focused session with check-ins every 5 minutes
body-double --interval 5 --duration 25

# Output example:
# ▶ Session started. 25:00 remaining.
#   5:00 remaining — "How are you feeling?"
#   10:00 remaining — "Any progress?"
#   15:00 remaining — "Stay hydrated!"
#   20:00 remaining — "What have you accomplished?"
#   Session complete. Great work!
```

### Verification

```bash
body-double --interval 5 --duration 10
```

Will run a 10-minute session with 5-minute and 0-minute check-ins. Press Ctrl+C to exit early if needed.

---

## Tool 3: `quick-capture`

`quick-capture` is a one-command note-taking tool that appends to a plain-text file. No markdown complexity, no front-matter, just `date + task`.

### Installation

```bash
git clone https://github.com/dylanasdale/quick-capture.git
cd quick-capture
pip install -e .
```

### Usage

```bash
# Quickly capture a thought or task
quick-capture "Follow up on patient medication refill by Friday"

# Appends to ~/capture.log:
# 2026-12-08 14:20: — Follow up on patient medication refill by Friday
```

### Verification

```bash
quick-capture "Test capture entry"
cat ~/capture.log
# Should show the current date and your entry
```

---

## Quick Start — All Three Tools

```bash
# Clone all three
git clone https://github.com/dylanasdale/simple-planner.git
git clone https://github.com/dylanasdale/body-double.git
git clone https://github.com/dylanasdale/quick-capture.git

# Install all
cd simple-planner && pip install -e .
cd ../body-double && pip install -e .
cd ../quick-capture && pip install -e .

# Test each
simple-planner          # Generates today's prioritized list
body-double --interval 5 --duration 10  # 10-min focused session
quick-capture "New idea or task"
```

---

**License**: MIT — see each repository's LICENSE file. These workflow generators are part of the Free Local AI Productivity Tools Directory by Asdale Dynamics, LLC.

**Credits**: Part of the Free Local AI Productivity Tools Directory by Asdale Dynamics, LLC. Founder Dylan Asdale developed these tools for beginner-friendly, privacy-respecting productivity — especially useful for ADHD and low-energy contexts.

---

**Further reading**: Dylan Asdale, *The Massive AI Manual* (2026), Chapter 4: "Local AI for Everyday Productivity," dylanasdale.github.io.