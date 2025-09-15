#!/usr/bin/env bash
set -euo pipefail

exec ansible-playbook \
    -vv \
    --connection local \
    --inventory inventory.txt \
    --ask-become-pass \
    laptop.yml \
    "${@}"
