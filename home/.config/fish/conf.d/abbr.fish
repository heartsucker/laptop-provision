# bashisms
abbr --add !! --position anywhere --function __last_command
abbr --add !!! --position anywhere --function __last_argument

# use `..` for `cd ../` and `...` for `cd ...` etc.
function multicd
    echo cd (string repeat -n (math (string length -- $argv[1]) - 1) ../)
end
abbr --add dotdot --regex '^\.\.+$' --function multicd

# ls
abbr --add --position command ls -- 'ls -lhA'

# git
abbr --add --position command gs -- 'git status'
abbr --add --position command glg -- 'git log'
abbr --add --position command gd -- 'git diff'
abbr --add --position command gds -- 'git diff --staged'
abbr --add --position command gg -- 'git rev-list --all | xargs git grep -E'

# misc
abbr --add --position command v -- 'nvim'
abbr --add --position command c -- 'cargo'
abbr --add --position command tf -- 'terraform'
abbr --add --position command dc -- 'docker compose'
abbr --add --position command pc -- 'podman compose'
abbr --add --position command json -- 'jq . -C | less -R'
abbr --add --position command my-ip -- 'dig +short myip.opendns.com @resolver1.opendns.com'
