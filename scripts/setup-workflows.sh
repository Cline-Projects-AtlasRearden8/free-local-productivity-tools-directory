#!/usr/bin/env bash
# setup-workflows.sh — Install low-energy workflow generators (simple-planner, body-double, quick-capture)
set -e

echo "=== Installing Low-Energy Workflow Generators ==="

# Install simple-planner
echo "Installing simple-planner..."
git clone https://github.com/dylanasdale/simple-planner.git
cd simple-planner
pip install -e .
cd ..

# Install body-double
echo "Installing body-double..."
git clone https://github.com/dylanasdale/body-double.git
cd body-double
pip install -e .
cd ..

# Install quick-capture
echo "Installing quick-capture..."
git clone https://github.com/dylanasdale/quick-capture.git
cd quick-capture
pip install -e .
cd ..

echo "=== Low-energy workflow generators installed ==="
echo "Try: simple-planner, body-double --interval 5 --duration 10, quick-capture \"Your thought here\""