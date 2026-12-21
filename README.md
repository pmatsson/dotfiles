# dotfiles

```sh
sudo dnf install stow
git clone git@github.com:pmatsson/dotfiles.git ~/git/personal/dotfiles
rm ~/.bashrc ~/.bash_profile
cd ~/git/personal/dotfiles && stow --target="$HOME" bash git nvim tmux lazygit scripts i3 gtk
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
```

`rm` clears the distro default bash files so stow can link its own.

## fedora (i3)

```sh
sudo dnf install neovim fzf python3-i3ipc picom
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
gsettings set org.gnome.desktop.interface gtk-theme Adwaita-dark
```

`python3-i3ipc` is for `scripts/autotiling`. The i3 config starts
`i3-session.target` so xdg-desktop-portal runs (dark mode in browsers,
file pickers, screen sharing).
