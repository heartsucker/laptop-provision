#!/usr/bin/env bash
set -euo pipefail

if ! groups | grep -q sudo; then
    su - root -c "usermod -a -G sudo $USER"
fi

sudo apt install -y \
    python3-pip \
    pipx

pipx install uv

uv tool install ansible-core

ansible-galaxy collection install -r requirements.yml
