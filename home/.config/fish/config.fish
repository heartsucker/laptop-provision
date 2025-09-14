# unset greeting
set -g fish_greeting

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
