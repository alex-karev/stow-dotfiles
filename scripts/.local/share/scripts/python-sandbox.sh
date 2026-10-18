#!/usr/bin/env bash
SANDBOX_DIR="$HOME/.local/share/python-sandbox"
ENV_DIR="$SANDBOX_DIR/.venv"
PY_VER="3.11"
UV="$HOME/.local/bin/uv"
export UV_PROJECT_ENVIRONMENT="$ENV_DIR"
mkdir -p $ENV_DIR
cd $SANDBOX_DIR
if [ ! -f "$SANDBOX_DIR/pyproject.toml" ]; then
  $UV init
fi
if [ ! -d "$ENV_DIR" ]; then
  $UV venv --python "$PY_VER" "$ENV_DIR"
fi
export VIRTUAL_ENV="$ENV_DIR"
if [ -f uv.lock ]; then
  $UV sync -q --frozen || uv sync -q
else
  $UV sync -q
fi
read -r -d '' PYTHON_INIT << 'EOF'
import pyperclip
from pyperclip import copy as wl_copy
from pyperclip import paste as wl_paste
EOF
USE_IPYTHON=false
for arg in "$@"; do
  if [ "$arg" = "-i" ]; then
    USE_IPYTHON=true
    break
  fi
done
if $USE_IPYTHON; then
  $ENV_DIR/bin/ipython --no-banner --quick -i -c "$PYTHON_INIT"
else
  $ENV_DIR/bin/python -q -i -c "$PYTHON_INIT"
fi

