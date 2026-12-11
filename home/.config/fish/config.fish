# unset greeting
set -g fish_greeting

# turn off (light gray) suggestions (seemingly part of tab completion)
set -g fish_autosuggestion_enabled 0

set extra_dirs \
    ~/.local/bin \
    ~/.cargo/bin \
    ~/go/bin \
    /usr/local/go/bin

for dir in $extra_dirs
    if test -d $dir
        fish_add_path -g $dir
    end
end

# let pinentry prompt in the current terminal
set -gx GPG_TTY (tty)
