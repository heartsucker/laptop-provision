#!/bin/bash
set -e
set -u
set -o pipefail
set -x

get_script_dir() {
  declare src="${BASH_SOURCE[0]}"
  declare dir=

  while [ -h "$src" ]; do
    dir="$(cd -P "$(dirname "$src")" && pwd)"
    src="$(readlink "$src")"
    [[ "$src" != /* ]] && src="$dir/$src"
  done
  cd -P "$(dirname "$src")" && pwd
}

script_dir="$(get_script_dir)"
declare -r script_dir
cd "$script_dir"


### MAIN ###

# apt / tor 
echo 'deb http://deb.torproject.org/torproject.org jessie main' > /etc/apt/sources.list.d/tor-http.list
echo 'deb-src http://deb.torproject.org/torproject.org jessie main' >> /etc/apt/sources.list.d/tor-http.list
# TODO onion address for debian

# apt-repos
echo 'deb http://ftp.debian.org/debian jessie non-free' > /etc/apt/sources.list.d/debian-jessie-non-free.list
echo 'deb http://ftp.debian.org/debian jessie contrib' > /etc/apt/sources.list.d/debian-jessie-contrib.list
echo 'deb http://ftp.debian.org/debian jessie-backports main' > /etc/apt/sources.list.d/debian-jessie-backports-main.list

apt-get update
apt-get autoremove -y -f

# basic tools
apt-get install -y at \
                   cron \
                   curl \
                   git \
                   htop \
                   iftop \
                   jq \
                   nmap \
                   ntp \
                   tree \
                   vim

# big programs
apt-get install -y icedove \
                   enigmail \
                   keepass2 \
                   firefox-esr \
                   vlc

# misc.
apt-get install -y ddate \
                   ffmpeg \

# packages for C extensions
apt-get install -y libssl-dev \
                   libffi-dev \
                   libssl-dev


# python stuff
apt-get install -y build-essential \
                   python \
                   python3 \
                   python-dev \
                   python3-dev 

easy_install  -U pip

pip3 install -U requests[security] \
                diceware \
                virtualenv \
                ansible

# drivers
apt-get install -y firmware-iwlwifi \
                   firmware-realtek

# xmonad stuff
apt-get install -y xmonad \
                   libghc-xmonad-dev \
                   libghc-xmonad-contrib-dev

# gpg
apt-get install -y gnupg gnupg2

mkdir -p                      /home/heartsucker/.gnupg
chmod 0700                    /home/heartsucker/.gnupg
chown heartsucker:heartsucker /home/heartsucker/.gnupg

cp "$script_dir/files/home/heartsucker/.gnupg/gpg.conf" /home/heartsucker/.gnupg
chmod 0600                    /home/heartsucker/.gnupg/gpg.conf
chown heartsucker:heartsucker /home/heartsucker/.gnupg/gpg.conf

# tor
gpg2 --keyserver pool.sks-keyservers.net --recv-key A3C4F0F979CAA22CDBA8F512EE8CBC9E886DDD89
gpg2 --export A3C4F0F979CAA22CDBA8F512EE8CBC9E886DDD89 | apt-key add -

apt-get install -y deb.torproject.org-keyring \
	           tor \
                   torbrowser-launcher

# virtualbox
apt-get install linux-headers-$(uname -r|sed 's,[^-]*-[^-]*-,,') \
	        virtualbox

# finally
apt-get dist-upgrade -y -f

# gnome stuff
# disable keyring hijacking
rm -rf /etc/xdg/autostart/gnome-keyring-gpg.desktop \
       /etc/xdg/autostart/gnome-keyring-ssh.desktop

# vagrant
if ! hash vagrant &> /dev/null; then
  curl https://releases.hashicorp.com/vagrant/1.8.4/vagrant_1.8.4_x86_64    .deb > ~/vagrant.deb
  dpkg -i ~/vagrant.deb
fi

# home
cp "$script_dir/files/home/heartsucker/.bash_aliases" /home/heartsucker
chmod 0600                    /home/heartsucker/.bash_aliases
chown heartsucker:heartsucker /home/heartsucker/.bash_aliases


cp "$script_dir/files/home/heartsucker/.bash_profile" /home/heartsucker
chmod 0600                    /home/heartsucker/.bash_profile
chown heartsucker:heartsucker /home/heartsucker/.bash_profile

cp "$script_dir/files/home/heartsucker/.bashrc" /home/heartsucker
chmod 0600                    /home/heartsucker/.bashrc
chown heartsucker:heartsucker /home/heartsucker/.bashrc

cp "$script_dir/files/home/heartsucker/.gitconfig" /home/heartsucker
chmod 0600                    /home/heartsucker/.gitconfig
chown heartsucker:heartsucker /home/heartsucker/.gitconfig

cp "$script_dir/files/home/heartsucker/.profile" /home/heartsucker
chmod 0600                    /home/heartsucker/.profile
chown heartsucker:heartsucker /home/heartsucker/.profile

cp "$script_dir/files/home/heartsucker/.vimrc" /home/heartsucker
chmod 0600                    /home/heartsucker/.vimrc
chown heartsucker:heartsucker /home/heartsucker/.vimrc

mkdir -p /home/heartsucker/.ssh/
chmod 0700                    /home/heartsucker/.ssh/
chown heartsucker:heartsucker /home/heartsucker/.ssh/
cp "$script_dir/files/home/heartsucker/.ssh/config" /home/heartsucker/.ssh
chmod 0600                    /home/heartsucker/.ssh/config
chown heartsucker:heartsucker /home/heartsucker/.ssh/config

mkdir -p /home/heartsucker/.xmonad/
chmod 0700                    /home/heartsucker/.xmonad/
chown heartsucker:heartsucker /home/heartsucker/.xmonad/
cp "$script_dir/files/home/heartsucker/.ssh/config" /home/heartsucker/.xmonad
chmod 0600                    /home/heartsucker/.xmonad/xmonad.hs
chown heartsucker:heartsucker /home/heartsucker/.xmonad/xmonad.hs

