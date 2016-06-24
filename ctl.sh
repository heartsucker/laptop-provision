#!/bin/bash
set -e
set -o pipefail

# All the things scriptable should be linked here
# To see full usage help text, run: <script-name> help

echo_bold() {
  echo -e "\033[1;37m$@\033[0m"
}

get_script_dir() {
  declare src="${BASH_SOURCE[0]}"
  declare dir=

  while [ -h "$src" ]; do
    dir="$(cd -P "$(dirname "$src")" && pwd)"
    src="$(readlink "$src")"
    [[ "$src" != /* ]] && src="$dir/$src"
  done
  cd -P "$(dirname "$src")" && pwd
}

script_dir="$(get_script_dir)"
declare -r script_dir
cd "$script_dir"

### ACTIONS ###
# keep in alphabetical order for the help output

action-deploy() {
  # HELPDOC: deploy configuration to local laptop
  cd "$script_dir/ansible"
  ansible-playbook --connection local --extra-vars 'env=laptop' --ask-become-pass -i ansible-inventory laptop.yml
}

action-help() {
  # HELPDOC: print this message and exit
  # Local var because of grep
  declare helpdoc='HELP'
  helpdoc+='DOC'
  declare script_name
  script_name=$(basename $0)

  echo "Usage: $script_name [action] [[action] ...]"
  echo 'Actions:'
  grep "$helpdoc" "$script_dir/$script_name" -B 1 | egrep -v '^--$' | sed -e "s/# $helpdoc: /  /g" | \
    sed -e 's/\(^action-\)\([^\\\(]*\)\(.*\)/\2:/g' | sed -e 's/^/    /g'
}

action-test() {
  # HELPDOC: run ansible and python tests
  echo_bold 'Running tests for ansible'
  cd "$script_dir/ansible"
  ansible-playbook --syntax-check -i vagrant-inventory *.yml
}

### MAIN SCRIPT ###

if [ -z "$1" ]; then
  echo 'No actions provided!' >&2
  action-help >&2
  exit 1
fi

declare -r action="$1"
shift 1

if ! echo "$action" | egrep -q '^[a-zA-Z0-9\-]*$' || ! type "action-${action}" &> /dev/null; then
  echo "Invalid action name: '$action'" >&2
  action-help >&2
  exit 1
fi

trap 'echo_bold "Everything went horribly" >&2' EXIT

eval "action-${action}" "$@"

trap - EXIT

exit 0
