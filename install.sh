#!/bin/bash
# XTTS Voice Cloning Installer
# Installs local TTS with voice cloning capability

set -e

echo "🎤 XTTS Voice Cloning Installer"
echo "================================"

# Check Python
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 not found. Please install Python 3.8+"
    exit 1
fi

PYTHON_VERSION=$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')
echo "✅ Python $PYTHON_VERSION found"

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Create XTTS venv if needed
if [ ! -d "xtts/venv" ]; then
    echo "📦 Creating XTTS virtual environment..."
    mkdir -p xtts
    python3 -m venv xtts/venv
fi

# Activate and install
echo "📥 Installing XTTS dependencies (this may take a few minutes)..."
source xtts/venv/bin/activate
pip install --upgrade pip wheel setuptools -q
pip install TTS soundfile librosa numpy -q

# Create voices directory
mkdir -p voices

# Test installation
echo "🧪 Testing installation..."
python3 -c "from TTS.api import TTS; print('✅ XTTS installed successfully')"

# Create quick-clone script
cat > clone_voice.py << 'CLONE_SCRIPT'
#!/usr/bin/env python3
"""
Quick Voice Cloning Script
Usage: python clone_voice.py <reference.wav> <text> [output.wav]
"""
import sys
import os
from TTS.api import TTS
import soundfile as sf

def clone_voice(reference_path, text, output_path="output.wav", speed=1.0):
    print("Loading XTTS v2...")
    tts = TTS("tts_models/multilingual/multi-dataset/xtts_v2", gpu=False)
    
    print(f"Cloning from: {reference_path}")
    wav = tts.tts(
        text=text,
        speaker_wav=reference_path,
        language="en",
        speed=speed
    )
    
    sf.write(output_path, wav, 22050)
    print(f"✅ Saved to: {output_path}")
    return output_path

if __name__ == "__main__":
    if len(sys.argv) < 3:
        print("Usage: python clone_voice.py <reference.wav> <text> [output.wav] [speed]")
        print("Example: python clone_voice.py voices/jarvis_ref.wav 'Hello Jeff' jarvis_hello.wav 1.1")
        sys.exit(1)
    
    ref = sys.argv[1]
    text = sys.argv[2]
    out = sys.argv[3] if len(sys.argv) > 3 else "output.wav"
    speed = float(sys.argv[4]) if len(sys.argv) > 4 else 1.0
    
    clone_voice(ref, text, out, speed)
CLONE_SCRIPT

chmod +x clone_voice.py

echo ""
echo "================================"
echo "✅ Installation complete!"
echo ""
echo "Usage:"
echo "  source xtts/venv/bin/activate"
echo "  python clone_voice.py voices/jarvis_ref.wav 'Hello world' output.wav"
echo ""
echo "Voice references are stored in: $SCRIPT_DIR/voices/"
echo "================================"
