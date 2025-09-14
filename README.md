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

## Manually installed things

Mostly documenting so they can be 1) readded on other devices and 2) removed later

- apt repos and software
    - signal desktop
    - slack desktop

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

In "Default Applications", set the Terminal to Alacritty

### Etc.

- pbcopy/pbpaste equivalents
- missing sys tray / panel for audio
- stuck mute button
- double wifi icon?
- figure out unicode/emoji font problem (nvim/noice, lsd)
- wallpaper
    - xfce
    - awesome
- Configure unattended upgrades
- Set up per-dir git/ssh rules
- Check GPG config is modern/secure
- `lsd` over `ls`
- fzf: set up for tab completion
- NeoVim
  - setup default tab sizes
  - `nvim-config-local`
  - `treesitter`
  - set up LSP
  - add greeter
  - look up plugin `noice`
- Look at `helix` to replace `neovim`
