#!/usr/bin/env bash
set -euo pipefail

    #--ask-become-pass \

exec ansible-playbook \
    -vv \
    --connection local \
    --inventory inventory.txt \
    laptop.yml \
    "${@}"
