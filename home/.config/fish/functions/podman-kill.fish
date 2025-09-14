function podman-kill --description "kill all podman containers"
    if not command -q podman
        echo '`podman` command missing' >&2
        return 1
    end

    set -l containers (podman ps -aq)
    if test $status -ne 0
        echo '`podman` command failed' >&2
        return 1
    end

    if test -n $containers
        podman rm -f $containers
    end
end
