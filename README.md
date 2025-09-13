# laptop-provision

Provisioning my laptop and saving all my configs.

## Setup

These are docs for how to set up a new laptop/machine.

```sh
# first time only
./bootstrap.sh

# all other times
./provision.sh
```

## Remove

- pitch
    - apt
        - direnv

## TODOs

Add these to ansible

Set `awesome` as WM

```sh
xfconf-query -c xfce4-session -p /sessions/Failsafe/Client0_Command -t string -s "awesome" -a
```

Add `--indicator` to `/etc/xdg/autostart/nm-applet.desktop`

```ini
Exec=nm-applet --indicator
```

```sh
apt install -y podman podman-compose
```

- Swap `bash` for `fish`
- Swap `xterm` for `alacritty`
- install
  - tree
  - ripgrep
  - fd-find
  - fzf
    - set up for tab completion
- NeoVim
  - setup spell files
  - setup default tab sizes
  - `nvim-config-local`
  - `treesitter`
  - set up LSP
  - add greeter
  - look up plugin `noice`
- Look at `helix` to replace `neovim`
