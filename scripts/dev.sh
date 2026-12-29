#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

VENV=".venv"
PYTHON="$VENV/bin/python"
PORT="${PORT:-8501}"

if [ ! -x "$PYTHON" ]; then
  if command -v uv >/dev/null 2>&1; then
    uv venv "$VENV" --python python3
  else
    python3 -m venv "$VENV"
  fi
fi

if ! "$PYTHON" -c "import streamlit, pandas, matplotlib, reportlab, pyarrow, PIL" >/dev/null 2>&1; then
  if command -v uv >/dev/null 2>&1; then
    uv pip install --python "$PYTHON" -r requirements.txt
  else
    "$PYTHON" -m pip install -r requirements.txt
  fi
fi

exec "$PYTHON" -m streamlit run app.py \
  --server.headless true \
  --server.address 0.0.0.0 \
  --server.port "$PORT" \
  --browser.gatherUsageStats false
