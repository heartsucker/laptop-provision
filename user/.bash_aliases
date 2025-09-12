alias gs='git status'
alias glg='git lg'
alias gd='git diff'
alias gds='git diff --staged'
alias gg='git rev-list --all | xargs git grep -E'

alias my-ip='dig +short myip.opendns.com @resolver1.opendns.com'

alias dc='docker compose'
alias c='cargo'
alias v='nvim'
alias tf='terraform'

alias docker-kill='docker rm -f $(docker ps -aq)'


cssh() {
    ssh -i ~/.ssh/corvint_digital_ocean_rsa "root@${1:?'missing host'}"
}

bssh() {
    ssh -i ~/.ssh/brassy_endomorph_digital_ocean "root@${1:?'missing host'}"
}

assh() {
    ssh -i ~/.ssh/anarchist_archive_digital_ocean "root@${1:?'missing host'}"
}
