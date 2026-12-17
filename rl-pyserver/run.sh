#!/bin/sh
# Starts the RL server. On the first run it creates the venv and installs the dependencies.
set -e

# Run from this script's folder (main.py loads checkpoint.pth relative to it).
cd "$(dirname "$0")"

if [ ! -x venv/bin/python ]; then
    PY=""
    for candidate in python3.13 python3.12 python3.11 python3.10 python3; do
        if command -v "$candidate" >/dev/null 2>&1 &&
           "$candidate" -c 'import sys; sys.exit(sys.version_info < (3, 10))' 2>/dev/null; then
            PY="$candidate"
            break
        fi
    done
    if [ -z "$PY" ]; then
        echo "Python 3.10 or newer is required (on macOS: brew install python@3.12)."
        exit 1
    fi
    echo "Creating venv with $PY ($("$PY" --version))..."
    "$PY" -m venv venv
    rm -f venv/.requirements-installed
fi

# Install dependencies when requirements.txt is newer than the last install.
if [ ! -f venv/.requirements-installed ] || [ requirements.txt -nt venv/.requirements-installed ]; then
    echo "Installing dependencies..."
    venv/bin/python -m pip install -r requirements.txt
    touch venv/.requirements-installed
fi

exec venv/bin/python main.py
