function docker-kill --description "kill all docker containers"
    set -l containers (docker ps -aq)
    if test $status -ne 0
        echo '`docker` command failed' >&2
        return 1
    end

    if test (count $containers) -gt 0;
        docker rm -f $containers
    end
end
