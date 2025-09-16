#!/bin/bash

sudo apt update
sudo DEBIAN_FRONTEND=noninteractive apt install -y emacs aria2

curl -LsSf https://astral.sh/uv/install.sh | sh
