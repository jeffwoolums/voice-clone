# Voice Clone

Local voice cloning using XTTS v2. Clone any voice from a 30-60 second sample.

## Quick Start

```bash
./install.sh
source xtts/venv/bin/activate
python clone_voice.py voices/jarvis_ref.wav "Hello, I am your AI assistant" output.wav
```

## Adding New Voices

1. Get a clean 30-60 second audio sample (WAV/MP3)
2. Copy to `voices/` directory
3. Use as reference in clone command

## Voice Identities

| Agent | Reference File | Status |
|-------|---------------|--------|
| Jackbot | TBD | 🔜 |
| Codex | TBD | 🔜 |
| KIMI | TBD | 🔜 |
| JARVIS | jarvis_ref.wav | ✅ |

## Requirements

- Python 3.8+
- ~4GB disk space for model
- macOS/Linux (Windows untested)

## License

MIT
