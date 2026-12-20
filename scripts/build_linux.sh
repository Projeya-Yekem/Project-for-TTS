#!/usr/bin/env bash
set -euo pipefail
echo "=== Building Kurmanji-TTS for Linux ==="
# The project ships one complete environment: .build-venv (fallback: .venv if created).
ENV_DIR=".build-venv"
if [ ! -d "$ENV_DIR" ] && [ -d ".venv" ]; then ENV_DIR=".venv"; fi
source "$ENV_DIR/bin/activate"
pip install -r requirements-build.txt
flet pack main.py --name "Kurmanji-TTS" --add-data "THIRD-PARTY-LICENSES.md:."
echo "Build finished! Copy models/ and piper/ alongside dist/Kurmanji-TTS or run setup_runtime.py."
