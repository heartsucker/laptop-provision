#!/bin/bash
set -e
set -o pipefail

get_script_dir() {
  local src="${BASH_SOURCE[0]}"
  while [ -h "$src" ]; do
    local dir="$(cd -P "$(dirname "$src")" && pwd)"
    local src="$(readlink "$src")"
    [[ "$src" != /* ]] && src="$dir/$src"
  done
  echo "$(cd -P "$(dirname "$src")" && pwd)"
}

declare -r script_dir=$(get_script_dir)
cd "$script_dir"

update() {
  declare -r dir="$1"
  if [ -d "$dir" ]; then
    cd "$dir"
    echo "Updating $dir"

    if [ -d .git ]; then
      git fetch --all
      git submodule update --recursive

      if [ $(git status --porcelain | wc -l) -eq 0 ]; then
        git pull --rebase
        if [ $? -ne 0 ]; then git rebase --abort; fi
      fi

      for remote in $(git remote); do
        git remote prune "$remote"
      done
    fi
    echo "Done updating $dir"
  fi
}

for dir in `find . -mindepth 2 -maxdepth 2 -type d`; do
  update "$dir"
done

echo 'All repositories updated.'
