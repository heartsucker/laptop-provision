function docker-kill --description "kill all docker containers"
    if not command -q docker
        echo '`docker` command missing' >&2
        return 1
    end

    set -l containers (docker ps -aq)
    if test $status -ne 0
        echo '`docker` command failed' >&2
        return 1
    end

    if test -n $containers
        docker rm -f $containers
    end
end
