# Piper TTS Setup Guide — Offline Reading Assistance

**Piper** is a lightweight, high-quality text-to-speech engine that runs entirely offline. This guide walks through installation and basic usage on Linux, macOS, and Windows.

## Installation

### Linux (Ubuntu/Debian)

```bash
# Install system dependencies
sudo apt update && sudo apt install -y build-essential git

# Clone Piper repository
git clone https://github.com/rhasspy/piper.git
cd piper

# Build Piper
mkdir build && cd build
cmake ..
make -j$(nproc)

# Verify installation
./piper --version
```

### macOS

```bash
# Using Homebrew
brew install cmake

# Clone and build
git clone https://github.com/rhasspy/piper.git
cd piper
mkdir build && cd build
cmake ..
make -j$(sysctl -n hw.ncpu)

# Verify
./piper --version
```

### Windows

1. Install [Git for Windows](https://git-scm.com/download/win)
2. Install [CMake](https://cmake.org/download/) (ensure "Add CMake to PATH" is selected)
3. Install [Visual Studio Build Tools](https://visualstudio.microsoft.com/visual-cpp-build-tools/) for the MSVC compiler
4. Open a Developer Command Prompt for VS
5. Run:

```cmd
git clone https://github.com/rhasspy/piper.git
cd piper
mkdir build && cd build
cmake ..
cmake --build . --config Release
```

## Downloading a Voice Model

Piper requires a .onnx voice model. Download a free voice from the [Piper voices page](https://github.com/rhasspy/piper-voices):

```bash
# Example: Download a medium-quality voice
wget https://github.com/rhasspy/piper-voices/releases/download/voice-list/medium/en_US-lessac.onnx -O voices/en_US-lessac.onnx
```

## Basic Usage

### Command Line

```bash
# Synthesize text to audio file
./piper --model voices/en_US-lessac.onnx --output_file output.wav --text "Hello, this is a test of the Piper offline TTS engine."

# Listen directly (if audio player is available)
./piper --model voices/en_US-lessac.onnx --text "Hello, this is a test of the Piper offline TTS engine." | aplay
```

### Python Integration

```python
from piper import PiperVoice

# Load the voice model
voice = PiperVoice.load("voices/en_US-lessac.onnx")

# Synthesize text
voice.synthesize_streaming("This is a streaming output from Piper running entirely offline.", write_to_file="output_streaming.wav")
```

## Verification

Run the included test to confirm Piper is working offline:

```bash
./piper --model voices/en_US-lessac.onnx --text "Piper TTS is working entirely offline." --output_file test.wav
# Play back: aplay test.wav (Linux) or start test.wav (macOS)
```

## Troubleshooting

| Issue | Solution |
|---|---|
| `cmake error: could not create build directory` | Ensure you have write permissions in the piper directory, or use `sudo` cautiously |
| `onnxruntime not found` | Install: `pip install onnxruntime` or system package `libonnxruntime` |
| Audio output is garbled | Verify your sound card is selected; try a different sample rate with `--sample_rate 16000` |

---

**License**: MIT — this guide is free to modify and share. The Piper engine itself is MPL-2.0; this guide wraps it under MIT terms for the Asdale Dynamics directory.

**Credits**: Rhasspy project. This guide is part of the Free Local AI Productivity Tools Directory by Asdale Dynamics, LLC.