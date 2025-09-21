function h --wraps rg
    history -R | rg $argv
end
