#!/usr/bin/env bash
set -euo pipefail

exec ansible-playbook \
    -vv \
    --diff \
    --connection local \
    --inventory inventory.txt \
    --ask-become-pass \
    laptop.yml \
    "${@}"
