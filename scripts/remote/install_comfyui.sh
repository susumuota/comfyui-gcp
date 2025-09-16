#!/bin/bash

# https://github.com/comfyanonymous/ComfyUI#manual-install-windows-linux
git clone https://github.com/comfyanonymous/ComfyUI.git
cd ComfyUI || exit

uv venv -p 3.13
# shellcheck source=/dev/null
source .venv/bin/activate

# https://github.com/comfyanonymous/ComfyUI#nvidia
# CUDA 12.8
uv pip install torch torchvision torchaudio --extra-index-url https://download.pytorch.org/whl/cu128
# CUDA 12.9
# uv pip install torch torchvision torchaudio --extra-index-url https://download.pytorch.org/whl/cu129

# https://github.com/comfyanonymous/ComfyUI#dependencies
uv pip install -r requirements.txt


# custom nodes
cd custom_nodes || exit

# https://github.com/ltdrdata/ComfyUI-Impact-Pack#manual
git clone https://github.com/ltdrdata/ComfyUI-Impact-Pack
uv pip install -r ComfyUI-Impact-Pack/requirements.txt

# https://github.com/ltdrdata/ComfyUI-Impact-Subpack#manual-install-not-recommended
git clone https://github.com/ltdrdata/ComfyUI-Impact-Subpack
uv pip install -r ComfyUI-Impact-Subpack/requirements.txt

# https://github.com/city96/ComfyUI-GGUF#installation
git clone https://github.com/city96/ComfyUI-GGUF
uv pip install -r ComfyUI-GGUF/requirements.txt

cd ..
