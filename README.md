# Arch Hyprland Dotfiles

Author: Weston Preising\
Date: 2026-12-21

## Intro

An opinionated Arch Hyprland (Wayland) setup for development.
High level, this is a fairly basic tiling setup which emphasizes vim-based workflows and applications.
Some audio/video tools included for recording guitar.

Ported from my [arch_i3wm_dotfiles](https://github.com/WilderWes/arch_i3wm_dotfiles).

Packages marked (AUR) are installed via `paru`; everything else is in the Arch or CachyOS repos unless noted.

## CachyOS

Arch (`core`, `extra`, `multilib`) plus the [CachyOS repos](https://wiki.cachyos.org/features/optimized_repos/) (`x86-64-v3`) on btrfs.

- [linux-cachyos](https://github.com/CachyOS/linux-cachyos) -- desktop kernel (`linux-cachyos-headers` for dkms modules); `linux` as fallback
- [cachyos-settings](https://github.com/CachyOS/CachyOS-Settings) -- sysctl, udev and systemd defaults
- [cachyos-rate-mirrors](https://github.com/CachyOS/CachyOS-PKGBUILDS/blob/master/cachyos-rate-mirrors/cachyos-rate-mirrors) -- replaces `reflector`
- [chwd](https://github.com/CachyOS/chwd) -- hardware detection, installs driver profiles (`sudo chwd -a`)
  - [intel graphics](https://wiki.archlinux.org/title/Hardware_video_acceleration) -- `mesa intel-media-driver vpl-gpu-rt vulkan-intel lib32-vulkan-intel lib32-mesa intel-compute-runtime`
- [systemd-boot-manager](https://github.com/CachyOS/systemd-boot-manager) -- regenerates [systemd-boot](https://wiki.archlinux.org/title/Systemd-boot) entries on kernel updates (ESP mounted at `/boot`)
  - manually: `sudo sdboot-manage gen`
  - after uninstalling a kernel: `sudo sdboot-manage remove`

## System

### Package Management

- [paru](https://github.com/Morganamilo/paru) -- AUR helper
- [downgrade](https://github.com/archlinux-downgrade/downgrade) -- makes it easy to rollback a broken pkg
- [pacman-contrib](https://wiki.archlinux.org/title/Pacman) -- `pactree` shows dependency tree

### Hardware

- [alsa-firmware alsa-tools alsa-utils sof-firmware](https://wiki.archlinux.org/title/Advanced_Linux_Sound_Architecture) -- fixes thinkpad mute/micmute leds
- [bluez bluez-utils blueman](https://wiki.archlinux.org/title/Bluetooth) -- bluetooth stack + GUI (`sudo systemctl enable --now bluetooth`)
- [fwupd udisks2 udisks2-btrfs](https://wiki.archlinux.org/title/Fwupd) -- firmware updates via `fwupdmgr`
- [power-profiles-daemon](https://wiki.archlinux.org/title/CPU_frequency_scaling#power-profiles-daemon) -- power modes
- [battery thresholds](https://discussion.fedoraproject.org/t/how-to-set-battery-health-threshold/175092) -- charge between 75% and 80%
  - `echo 80 | sudo tee /sys/class/power_supply/BAT0/charge_control_end_threshold`
  - `echo 75 | sudo tee /sys/class/power_supply/BAT0/charge_control_start_threshold`

### Login & Security

- [ly](https://github.com/fairyglade/ly) -- tui-based display manager (`sudo systemctl enable ly@tty1`)
- [1password](https://1password.com/) (AUR) -- password manager desktop app (`$mod+p`)
  - [gnome-keyring seahorse](https://wiki.archlinux.org/title/GNOME/Keyring) -- keyring for 1password; `seahorse` is the keyring GUI
- [ufw](https://wiki.archlinux.org/title/Uncomplicated_Firewall) -- uncomplicated firewall (`sudo systemctl enable --now ufw`)

### Network & Printing

- [cloudflare-warp-bin](https://developers.cloudflare.com/warp-client/get-started/linux/) -- more secure internet, verify via [dnsleaktest.com](https://www.dnsleaktest.com/)
- [systemd-resolved](https://wiki.archlinux.org/title/Systemd-resolved#DNS) -- stops warp/NetworkManager racing over `/etc/resolv.conf` (warp still replaces it while connected)
  - `sudo ln -sf ../run/systemd/resolve/stub-resolv.conf /etc/resolv.conf && sudo systemctl enable --now systemd-resolved`
- [cups cups-pk-helper system-config-printer](https://wiki.archlinux.org/title/CUPS) -- printer support (`sudo systemctl enable --now cups.socket`)
- [avahi nss-mdns](https://wiki.archlinux.org/title/Avahi#Hostname_resolution) -- network printer discovery (`sudo systemctl enable --now avahi-daemon`)
  - `/etc/nsswitch.conf`: `hosts: mymachines mdns_minimal [NOTFOUND=return] resolve [!UNAVAIL=return] files myhostname dns`
  - `/etc/systemd/resolved.conf`: `MulticastDNS=resolve`, see [wiki](https://wiki.archlinux.org/title/Systemd-resolved#mDNS)
  - firewall: `sudo ufw allow from 192.168.0.0/24` (whole LAN; use your own subnet, see `ip route`)
- [tailscale](https://tailscale.com/) -- mesh vpn (`sudo systemctl enable --now tailscaled`)
  - [taildrop](https://tailscale.com/docs/features/taildrop) -- airdrop alternative between iphone and computer (`tailscale file get ~/Downloads`)

## Hyprland

### Desktop

- [hyprland](https://wiki.archlinux.org/title/Hyprland) -- `hyprland xorg-xwayland`; no gaps, rounding, blur or animations
  - input: caps lock → ctrl, flat mouse accel, tap-to-click, natural scrolling, see [config options](https://wiki.hypr.land/configuring/core/config-options/#input)
- [hypridle](https://wiki.hypr.land/hypr-ecosystem/user/hypridle/) + [hyprlock](https://wiki.hypr.land/hypr-ecosystem/user/hyprlock/) -- lock after 5 min, suspend after 6 min, `$mod+Escape` to lock
  - if hyprlock ever hangs: from another TTY, `pkill -USR1 hyprlock` unlocks
- [xdg-desktop-portal-hyprland xdg-desktop-portal-gtk](https://wiki.archlinux.org/title/XDG_Desktop_Portal) -- screensharing + file picker
- [waybar](https://github.com/Alexays/Waybar) -- status bar; starts hidden, `$mod+Tab` shows/hides it
  - `otf-font-awesome` -- icons
  - [network-manager-applet](https://wiki.archlinux.org/title/NetworkManager) -- network icon
- [rofi](https://github.com/davatorium/rofi) -- app launcher
- [kanshi](https://wiki.archlinux.org/title/Kanshi) -- auto switch laptop/docked (any external output)
- [gammastep](https://gitlab.com/chinstrap/gammastep) -- bluelight filter (redshift fork with wayland support)
  - `gtk3 libappindicator python-gobject python-pyxdg` -- for `gammastep-indicator` tray icon
- [grim](https://sr.ht/~emersion/grim/) + [slurp](https://github.com/emersion/slurp) -- screenshot area to clipboard (`Print`)
- [wl-clipboard](https://github.com/bugaevc/wl-clipboard) -- clipboard (`wl-copy`/`wl-paste`)
- [brightnessctl](https://github.com/Hummer12007/brightnessctl) + [playerctl](https://github.com/altdesktop/playerctl) -- brightness and media keys
- [lxqt-policykit](https://github.com/lxqt/lxqt-policykit) -- program to manage app privileges
- [xdg-user-dirs xdg-utils](https://wiki.archlinux.org/title/XDG_user_directories) -- standard home dirs (`xdg-user-dirs-update`) and `xdg-open`

### Theme & Fonts

- [qt5ct](https://github.com/desktop-app/qt5ct) + [qt6ct](https://github.com/trialuser02/qt6ct) + [adw-gtk-theme](https://github.com/lassekongo83/adw-gtk3) -- system wide darkmode, see [reddit thread](https://www.reddit.com/r/hyprland/comments/1h4abmt/how_do_i_apply_dark_theme/)
  - `gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'`
  - `gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'`
  - `environment` goes in `/etc/environment` -- qt theme, and fixes blank java windows, see [wiki](https://wiki.archlinux.org/title/Sway#Java_applications)
- [fonts](https://wiki.archlinux.org/title/Fonts) -- `noto-fonts noto-fonts-cjk noto-fonts-emoji`, `ttf-jetbrains-mono`
- [fontconfig](https://wiki.archlinux.org/title/Font_configuration) -- font rendering, and `monospace` aliased to JetBrains Mono NL

## Terminal & Coding

### Terminal

- [ghostty](https://ghostty.org/) -- JetBrains Mono NL and Tokyo Night theme; Nerd Font icons are built in, so no patched font needed
- [fish](https://fishshell.com/) -- shell
- [starship](https://starship.rs/) -- terminal prompt
- [fastfetch](https://github.com/fastfetch-cli/fastfetch) -- fetch system info on shell start

### CLI Tools

- [yazi](https://yazi-rs.github.io/docs/installation#arch) -- terminal file manager (`$mod+f`)
  - `sudo pacman -S yazi ffmpeg 7zip jq poppler fd ripgrep fzf zoxide resvg imagemagick`
- [ripgrep](https://github.com/BurntSushi/ripgrep) + [ripgrep-all](https://github.com/phiresky/ripgrep-all) -- fast grep; `rga` also searches pdfs, docx, epub, etc.
  - `pandoc-bin` (AUR) -- docx/epub/odt adapter
- [eza](https://github.com/eza-community/eza) -- ls replacement
- [bat](https://github.com/sharkdp/bat) -- cat replacement, themed with [bat-into-tokyo-night](https://github.com/0xTadash1/bat-into-tokyonight/tree/main) (`bat cache --build`)
- [htop](https://htop.dev/) + [btop](https://github.com/aristocratos/btop) -- process viewers
- [cpdf-bin](https://github.com/coherentgraphics/cpdf-binaries) (AUR) -- PDF manipulation CLI
- [man-db man-pages](https://wiki.archlinux.org/title/Man_page) -- local man pages
- [tldr](https://github.com/tldr-pages/tldr) -- quick cli tips n' tricks
- [cheat.sh](https://github.com/chubin/cheat.sh) -- additional cli tips n' tricks (needs `git python-virtualenv`)
  - `curl -fsSL https://raw.githubusercontent.com/chubin/cheat.sh/master/share/cht.sh.txt -o ~/.local/bin/cht.sh && chmod +x ~/.local/bin/cht.sh && cht.sh --standalone-install`

### Coding

- [neovim](https://neovim.io/) -- configured via [LazyVim](https://www.lazyvim.org/)
  - [luarocks](https://luarocks.org/) -- lua package manager
- [git](https://git-scm.com/) + [lazygit](https://github.com/jesseduffield/lazygit) + [github-cli](https://cli.github.com/) -- version control, git TUI, `gh`
- [docker](https://wiki.archlinux.org/title/Docker) -- `sudo systemctl enable --now docker && sudo usermod -aG docker $USER`
  - [devcontainer-cli](https://github.com/devcontainers/cli) -- `npm install -g @devcontainers/cli` (needs `npm`; lands in `~/.local/bin` via `.npmrc`)
- [zeal](https://github.com/zealdocs/zeal) -- store offline documentation for various languages

### Languages

- [C/C++](https://en.cppreference.com/) -- `clang`
  - [bear](https://github.com/rizsotto/Bear) -- reads compile commands from make and adds hints to `clangd`
- [python](https://www.python.org/) -- `uv`
  - `python-virtualenv python-matplotlib python-networkx python-pandas python-scipy python-scikit-learn python-pyarrow python-tabulate ipython`
  - `python-jupytext` (AUR) -- notebooks as plain text
- [latex](https://wiki.archlinux.org/title/TeX_Live) -- `texlive biber`, vimtex + sioyek
- Retired: [java](https://www.java.com/en/) (`jdk25-openjdk`) -- only needed for a class and internship; not my favorite
- On my list: [rust](https://rust-lang.org/) (`rust rust-analyzer`), [typst](https://typst.app/)

## Apps

### Files & Documents

- [thunar thunar-archive-plugin gvfs](https://wiki.archlinux.org/title/Thunar) -- GUI file manager with trash, auto-mount, extract/compress
  - [file-roller](https://gitlab.gnome.org/GNOME/file-roller) -- archive manager, does the extract/compress for `thunar-archive-plugin`
- [sioyek-git](https://github.com/ahrm/sioyek) (AUR) -- pdf viewer
  - [yad](https://github.com/v1cont/yad) -- allows printing from `sioyek-git`
- [libreoffice-fresh](https://wiki.archlinux.org/title/LibreOffice) -- see fonts, hunspell, etc on wiki
- [anki](https://apps.ankiweb.net/) -- flashcards
- [dropbox](https://wiki.archlinux.org/title/Dropbox) (AUR) -- cloud file sync

### Browsers

- [firefox](https://www.firefox.com/en-US/) -- main browser (`$mod+b`)
  - privacy: [uBlock Origin](https://ublockorigin.com/), [bypass-paywalls](https://gitflic.ru/user/magnolia1234), [1Password](https://1password.com/downloads/browser-extension)
  - youtube: [SponsorBlock](https://sponsor.ajay.app/), [Unhook](https://unhook.app/)
  - usability: [DarkReader](https://darkreader.org/), [vimium-c](https://github.com/gdh1995/vimium-c)
- [chromium](https://wiki.archlinux.org/title/Chromium) -- used for chrome specific needs (i.e. Google Meet 1080p support)
- [qutebrowser](https://qutebrowser.org/) -- used strictly for [Markdown Preview](https://github.com/iamcco/markdown-preview.nvim)

### Communication

- [vesktop-bin](https://vesktop.dev/) -- a better discord (`$mod+d`)
- [zoom](https://zoom.us/) (AUR)

## Music & Video

### Music

- [reaper](https://www.reaper.fm/) -- DAW
  - 2x UI scaling -- set `ui_scale=2` under `[.swell]` in `~/.config/REAPER/reaper.ini`, see [blog post](https://jbargu.github.io/en/post/reaper-linux-increase-menu-font/)
  - [reapack](https://reapack.com/) -- package manager for reaper extensions
  - [ReaBeat](https://github.com/b451c/ReaBeat) -- automatic bpm detection and grid alignment (installed via `reapack`)
- [transcribe](https://www.seventhstring.com/) (AUR) -- slow down audio, loop sections, transcribe by ear
- [pipewire](https://wiki.archlinux.org/title/PipeWire) -- audio server, `pipewire-alsa pipewire-pulse pipewire-jack pavucontrol`
- [realtime-privileges](https://wiki.archlinux.org/title/Realtime_process_management) -- low latency audio (`sudo usermod -aG realtime $USER`)

### Video

- [obs-studio](https://obsproject.com/) -- recording/streaming
  - `droidcam-obs-plugin` (AUR) -- phone as camera
  - `v4l2loopback-dkms usbmuxd` -- virtual camera + droidcam over usb
- [davinci-resolve-studio-aacfix](https://aur.archlinux.org/packages/davinci-resolve-studio-aacfix) (AUR) -- video editing; `davinci-resolve-studio` plus [resolve-aacfix](https://github.com/josephg/resolve-aacfix) for AAC audio in `.mp4`/`.mov`/`.mkv`
  - GPU: needs `intel-compute-runtime` (OpenCL); Preferences → System → Memory and GPU → GPU selection Manual, only "Intel Arc Graphics" (not "Intel Mesa Graphics")
  - Extras Download Manager: `sudo chown "$USER": /opt/resolve/Extras`
  - `davinci-ffmpeg-encoder-plugin` (AUR) -- hardware H.264/HEVC/AV1 export via VA-API
- [gstreamer](https://wiki.archlinux.org/title/GStreamer) -- codecs, `gst-libav gst-plugin-pipewire gst-plugin-va gst-plugins-base gst-plugins-good`
- [mpv](https://mpv.io/) + [imv](https://sr.ht/~exec64/imv/) -- video and image viewers
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) -- download videos/audio from YouTube

## AI Usage

- [Claude](https://claude.com/claude-code) -- used as a tutor and for routine maintenance (package audits, porting configs, README cleanup); design decisions are my own, and I review every line.
