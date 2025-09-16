#!/bin/bash

cd ComfyUI || exit

# shellcheck source=/dev/null
source .venv/bin/activate

# CUDA
python main.py

cd ..
