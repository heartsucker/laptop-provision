# unset greeting
set --global fish_greeting

# turn off (light gray) suggestions (seemingly part of tab completion)
set --global fish_autosuggestion_enabled 0

set extra_dirs \
    ~/.local/bin \
    ~/.cargo/bin \
    ~/go/bin \
    /usr/local/go/bin

for dir in $extra_dirs
    if test -d $dir
        fish_add_path --global --prepend $dir
    end
end

# let pinentry prompt in the current terminal
set --global --export GPG_TTY (tty)
