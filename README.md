# dotfiles

```sh
sudo dnf install stow
git clone git@github.com:pmatsson/dotfiles.git ~/git/personal/dotfiles
rm ~/.bashrc ~/.bash_profile
cd ~/git/personal/dotfiles && stow --no-folding --target="$HOME" bash git nvim tmux lazygit scripts sway gtk alacritty wallpaper mako
```

`rm` clears the distro default bash files so stow can link its own.
`--no-folding` keeps apps from writing into the repo.

## fedora sway spin

```sh
sudo dnf install neovim fzf python3-i3ipc alacritty lazygit git-delta \
  sway swaybg swayidle swaylock waybar wmenu fuzzel grim slurp jq wl-clipboard \
  xdg-desktop-portal-wlr xdg-desktop-portal-gtk sway-systemd mako \
  network-manager-applet brightnessctl xfce-polkit ripgrep fd-find zoxide autossh
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
gsettings set org.gnome.desktop.interface gtk-theme Adwaita-dark
```

`python3-i3ipc` is for `scripts/autotiling`.

From the old i3 setup: `stow -D --target="$HOME" i3 picom dunst` on a checkout
that still has them, before stowing `sway`.

## font

alacritty and nvim use JetBrainsMono Nerd Font:

```sh
mkdir -p ~/.local/share/fonts/JetBrainsMonoNerdFont
curl -fsSL https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz \
  | tar -xJ -C ~/.local/share/fonts/JetBrainsMonoNerdFont --exclude='*Propo*' --wildcards 'JetBrainsMonoNerdFont*-Regular.ttf' 'JetBrainsMonoNerdFont*-Bold.ttf' 'JetBrainsMonoNerdFont*-Italic.ttf' 'JetBrainsMonoNerdFont*-BoldItalic.ttf'
fc-cache -f
```
