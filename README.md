# dotfiles

```sh
sudo dnf install stow
git clone git@github.com:pmatsson/dotfiles.git ~/git/personal/dotfiles
rm ~/.bashrc ~/.bash_profile
cd ~/git/personal/dotfiles && stow --target="$HOME" bash git nvim tmux lazygit scripts
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
```

`rm` clears the distro default bash files so stow can link its own.

KDE only: `stow --target="$HOME" konsole`
