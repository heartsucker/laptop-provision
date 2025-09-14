function docker-kill() {
    containers=$(docker ps -qa)
    if [[ -n "$containers" ]]; then
        docker rm -f "$containers"
    else
        echo 'No containers to kill'
    fi
}

function podman-kill() {
    containers=$(podman ps -qa)
    if [[ -n "$containers" ]]; then
        podman rm -f "$containers"
    else
        echo 'No containers to kill'
    fi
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
