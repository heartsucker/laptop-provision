alias gs='git status'
alias glg='git lg'
alias gd='git diff'
alias gds='git diff --staged'

alias my-ip='dig +short myip.opendns.com @resolver1.opendns.com'

alias dc='docker compose'
alias c='cargo'
alias v='vim'
alias vag='vagrant'
alias tf='terraform'

alias mkvenv='virtualenv -p $(which python3) venv'
alias venv='source ./venv/bin/activate'

alias docker-kill='docker rm -f $(docker ps -aq)'

function dind() {
    declare -r profile="${1:?'Missing profile'}"

    if ! [ -d "$HOME/.dind" ]; then
        echo 'Making ~/.dind'
        mkdir -m 0750 "$HOME/.dind" || return 1
    fi

    declare profile_path="$HOME/.dind/$profile"
    if ! [ -d  "$profile_path" ]; then
        echo "Making '$profile_path'"
        mkdir -m 0750 "$profile_path" || return 1
    fi

    container=$(docker run --rm --privileged -d -v $PWD:/src -v "$profile_path:/root/.docker" -w /src docker:dind)
    echo "Container running: $container"
    docker exec -it "$container" sh
    echo # to get newline
    echo Removing container
    docker rm -f "$container" > /dev/null || echo "Failed to remove $container"
}

cssh() {
    ssh -i ~/.ssh/corvint_digital_ocean_rsa "root@${1:?'missing host'}"
}

bssh() {
    ssh -i ~/.ssh/brassy_endomorph_digital_ocean "root@${1:?'missing host'}"
}

assh() {
    ssh -i ~/.ssh/anarchist_archive_digital_ocean "root@${1:?'missing host'}"
}
