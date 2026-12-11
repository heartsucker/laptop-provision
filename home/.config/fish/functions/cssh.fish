function cssh --wraps ssh
    if test (count $argv) -lt 1; or test -z $argv[1]
        echo 'Missing host' >&2
        return 1
    end

    ssh -o IdentitiesOnly=yes -i ~/.ssh/corvint_digital_ocean_rsa root@$argv[1] $argv[2..]
end
