#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$HOME/.config/nvim"

ln -sfn "$HOME/dotfiles/bashrc" "$HOME/.bashrc"
ln -sfn "$HOME/dotfiles/vimrc" "$HOME/.vimrc"

# Replace ~/.config/nvim if it exists and is not a symlink, then link
if [ -d "$HOME/.config/nvim" ] && [ ! -L "$HOME/.config/nvim" ]; then
    echo "removing existing local nvim directory to replace with symlink..."
    rm -rf "$HOME/.config/nvim"
fi
ln -sfn "$HOME/dotfiles/nvim" "$HOME/.config/nvim"

# Replace ~/.ctags.d if it exists and is not a symlink, then link
if [ -d "$HOME/.ctags.d" ] && [ ! -L "$HOME/.ctags.d" ]; then
    echo "removing existing local ctags directory to replace with symlink..."
    rm -rf "$HOME/.ctags.d"
fi
ln -sfn "$HOME/dotfiles/ctags.d" "$HOME/.ctags.d"

echo "dotfiles installed successfully:"
ls -la "$HOME/.bashrc" "$HOME/.vimrc" "$HOME/.config/nvim" "$HOME/.ctags.d"
