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

### Firefox

Extensions:

- uBlock Origin
- NoScript
- FF MultiAccount Containers
- HTTPS Everywhere
- Privacy Badger
- Snowflake (Tor)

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

- battery optimization
- colors
    - pick a less shit neovim theme
    - sync alacritty and neovim
    - set `LS_COLORS`
- missing sys tray / panel for audio
- stuck mute button / mute button lights?
- double wifi icon?
- figure out unicode/emoji font problem (nvim, lsd)
- wallpaper
    - xfce
    - awesome
- Configure unattended upgrades
- Set up per-dir git rules
- Set up per-dir ssh rules
- Check GPG config is modern/secure
- `lsd` over `ls`
- NeoVim
  - `treesitter`
  - setup default tab sizes
  - `nvim-config-local`
  - set up LSP
  - add greeter
  - add plugin `noice`
- Look at `helix` to replace `neovim`
