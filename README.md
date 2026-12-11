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
        - ruby
    - ~/.local/bin
        - circleci
- misc.
    - apt
        - gcloud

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

In "Default Applications", set the Terminal to Alacritty

Install `fisher`

```sh
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher
```

Install `nvm.fish`

```sh
fisher install jorgebucaran/nvm.fish
```

Install `terraform`

```sh
wget -O - https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install terraform
```

### Etc.

- flatpak
- deltachat via flatpak
- battery optimization
    - `powertop --auto-tune` or `cpufreqd`
- fish PS1
- fix tab size autocmd
- alacritty
    - ctrl+(+/-) for font sizes
- awesome multi monitor
- less ugly notifications
- bluetooth
- xfce dark mode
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
- Set up per-dir ssh rules
- Check GPG config is modern/secure
- `lsd` over `ls`
- NeoVim
  - `treesitter`
  - setup default tab sizes
  - `nvim-config-local`
  - set up LSP
  - add greeter
  - trick out lualine
  - add plugin `noice`
- httpie
- docker
- hadolint
- `torbrowser-launcher`
  - first add `contrib` to `sources.list`
- dangerzone
- onionshare
- xournal
- non-shit image viewer
- calibre
- Look at `helix` to replace `neovim`
- `libffi-dev`
- `cargo install cargo-audit --locked`
- tmux + alacritty
- cheese
- gnucash
- kaddressbook
