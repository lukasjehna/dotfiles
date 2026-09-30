#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$HOME/.config/nvim"

# --- for the very first setup ---
# mkdir -p "$HOME/dotfiles/nvim"
# mv "$HOME/.bashrc" "$HOME/dotfiles/bashrc"
# mv "$HOME/.vimrc" "$HOME/dotfiles/vimrc"
# mv "$HOME/.config/nvim/init.lua" "$HOME/dotfiles/nvim/init.lua"
# mv "$HOME/.config/nvim/init.vim.bak" "$HOME/dotfiles/nvim/init.vim.bak"

ln -sfn "$HOME/dotfiles/bashrc" "$HOME/.bashrc"
ln -sfn "$HOME/dotfiles/vimrc" "$HOME/.vimrc"

# replace ~/.config/nvim if exists, then link
if [ -d "$HOME/.config/nvim" ] && [ ! -L "$HOME/.config/nvim" ]; then
    echo "Removing existing local nvim directory to replace with symlink..."
    rm -rf "$HOME/.config/nvim"
fi
ln -sfn "$HOME/dotfiles/nvim" "$HOME/.config/nvim"

echo "Dotfiles installed successfully:"
ls -la "$HOME/.bashrc" "$HOME/.vimrc" "$HOME/.config/nvim"
