# dotfiles

```sh
sudo dnf install stow
git clone git@github.com:pmatsson/dotfiles.git ~/git/personal/dotfiles
rm ~/.bashrc ~/.bash_profile
cd ~/git/personal/dotfiles && stow --target="$HOME" bash git nvim tmux lazygit scripts i3 gtk alacritty wallpaper dunst picom
```

`rm` clears the distro default bash files so stow can link its own.

## fedora (i3)

```sh
sudo dnf install neovim fzf python3-i3ipc picom alacritty lazygit git-delta maim xclip \
  dmenu dunst feh xss-lock i3lock dex-autostart network-manager-applet brightnessctl \
  xfce-polkit ripgrep fd-find zoxide autossh
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
gsettings set org.gnome.desktop.interface gtk-theme Adwaita-dark
```

`python3-i3ipc` is for `scripts/autotiling`. The i3 config starts
`i3-session.target` so xdg-desktop-portal runs (dark mode in browsers,
file pickers, screen sharing).

## font

alacritty and nvim use JetBrainsMono Nerd Font:

```sh
mkdir -p ~/.local/share/fonts/JetBrainsMonoNerdFont
curl -fsSL https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz \
  | tar -xJ -C ~/.local/share/fonts/JetBrainsMonoNerdFont --exclude='*Propo*' --wildcards 'JetBrainsMonoNerdFont*-Regular.ttf' 'JetBrainsMonoNerdFont*-Bold.ttf' 'JetBrainsMonoNerdFont*-Italic.ttf' 'JetBrainsMonoNerdFont*-BoldItalic.ttf'
fc-cache -f
```
