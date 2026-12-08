#!/usr/bin/env bash
# setup-tts.sh — Install Piper TTS for offline reading assistance
set -e

echo "=== Installing Piper TTS ==="

# Install system dependencies
sudo apt update && sudo apt install -y build-essential git

# Clone Piper repository
git clone https://github.com/rhasspy/piper.git
cd piper

# Build Piper
mkdir build && cd build
cmake ..
make -j$(nproc)

# Download a free voice model
wget https://github.com/rhasspy/piper-voices/releases/download/voice-list/medium/en_US-lessac.onnx -O voices/en_US-lessac.onnx

# Verify installation
./piper --version

echo "=== Piper TTS installed successfully ==="