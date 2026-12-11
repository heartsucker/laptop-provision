function assh --wraps ssh
    if test (count $argv) -lt 1; or test -z $argv[1]
        echo 'Missing host' >&2
        return 1
    end

    ssh -o IdentitiesOnly=yes -i ~/.ssh/anarchist_archive_digital_ocean root@$argv[1] $argv[2..]
end
