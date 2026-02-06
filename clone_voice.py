#!/usr/bin/env python3
"""
XTTS v2 Test - Deeper voice + 10% faster
"""
import os
import sys
import torch
from TTS.api import TTS
import soundfile as sf
import numpy as np

# Test text
text = """Good morning, Jeff. I've reviewed your schedule and everything looks clear until noon. I noticed you have a project deadline coming up. Would you like me to help prioritize your tasks for today?"""

print("Loading XTTS v2...")
tts = TTS("tts_models/multilingual/multi-dataset/xtts_v2", gpu=False)

# Reference voice - using a male sample
# XTTS clones from reference audio
reference_wav = os.path.expanduser("~/developer/javabean/tts/voices/jarvis_ref.wav")

# Download/use a sample reference if needed
sample_ref = os.path.expanduser("~/Library/Application Support/tts/tts_models--multilingual--multi-dataset--xtts_v2/samples/en_sample.wav")

# Check which reference to use
if os.path.exists(reference_wav):
    speaker_wav = reference_wav
    print(f"Using custom reference: {reference_wav}")
elif os.path.exists(sample_ref):
    speaker_wav = sample_ref
    print(f"Using sample reference: {sample_ref}")
else:
    # Create a simple reference using piper or TTS built-in
    print("Creating reference audio...")
    # Use TTS built-in speakers if available
    speaker_wav = None

# Generate with XTTS
print("Generating speech...")
wav = tts.tts(
    text=text,
    speaker_wav=speaker_wav,
    language="en",
    speed=1.1  # 10% faster
) if speaker_wav else tts.tts(text=text, language="en", speaker=tts.speakers[0] if tts.speakers else None, speed=1.1)

# Convert to numpy for processing
wav_array = np.array(wav)

# No pitch shift needed - using natural JARVIS voice
print("Using natural JARVIS voice (no pitch modification)")

# Save output
output_path = "/tmp/xtts_engineer_v2.wav"
sf.write(output_path, wav_array, 22050)
print(f"✅ Saved to: {output_path}")

# Try to play
try:
    import sounddevice as sd
    sd.play(wav_array, 22050)
    sd.wait()
except:
    print(f"Play manually: afplay {output_path}")
