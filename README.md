# dotfiles

```sh
sudo dnf install stow
git clone git@github.com:pmatsson/dotfiles.git ~/git/personal/dotfiles
rm ~/.bashrc ~/.bash_profile
cd ~/git/personal/dotfiles && stow --no-folding --target="$HOME" bash git nvim tmux lazygit scripts sway gtk alacritty wallpaper mako
```

## packages

```sh
sudo dnf install neovim tmux fzf python3-i3ipc alacritty lazygit git-delta \
  sway swaybg swayidle swaylock waybar wmenu fuzzel grim slurp jq wl-clipboard \
  xdg-desktop-portal-wlr xdg-desktop-portal-gtk sway-systemd mako \
  network-manager-applet brightnessctl xfce-polkit ripgrep fd-find zoxide autossh ImageMagick
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
gsettings set org.gnome.desktop.interface gtk-theme Adwaita-dark
```

## font

```sh
mkdir -p ~/.local/share/fonts/JetBrainsMonoNerdFont
curl -fsSL https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz \
  | tar -xJ -C ~/.local/share/fonts/JetBrainsMonoNerdFont --exclude='*Propo*' --wildcards 'JetBrainsMonoNerdFont*-Regular.ttf' 'JetBrainsMonoNerdFont*-Bold.ttf' 'JetBrainsMonoNerdFont*-Italic.ttf' 'JetBrainsMonoNerdFont*-BoldItalic.ttf'
fc-cache -f
```

## lock and login screen

```sh
sudo sddm/install                                       # sddm theme
sddm-greeter-qt6 --test-mode --theme sddm/amber         # preview it
~/.config/scripts/mklockscreen [lock|login]             # redraw a background
```
