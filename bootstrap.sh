#!/bin/bash
set -e
set -u
set -o pipefail

# Bootstrap the Vagrant machine for sshing as heartsucker

if ! grep heartsucker /etc/passwd; then
  sudo useradd --shell /bin/bash heartsucker -m
fi

exit 0
