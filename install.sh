#!/bin/bash

DOTFILES="$HOME/dotfiles"

# link <src> [dst]
link() {
    local src="$DOTFILES/$1"
    local dst="$HOME/${2:-$1}"

    mkdir -p "$(dirname "$dst")"
    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
        local backup
        backup="$dst.bak.$(date +%Y%m%d%H%M%S)"
        mv "$dst" "$backup"
        echo "Backed up ${2:-$1} to $backup"
    fi
    ln -sfn "$src" "$dst"
    echo "Linked ${2:-$1}"
}

case "$(uname -s)" in
    Darwin*)
        link ".config/alacritty/darwin" ".config/alacritty"
        link ".config/kitty"
        link ".config/ghostty"
        link ".config/nvim"
        link ".config/tmux"
        link ".vimrc"
        ;;
    Linux*)
        link ".config/alacritty/linux" ".config/alacritty"
        link ".config/kitty"
        link ".config/ghostty"
        link ".config/nvim"
        link ".config/tmux"
        link ".vimrc"
        ;;
esac

git -C "$DOTFILES" config core.hooksPath .githooks
echo "Enabled git hooks"

echo "Done!"
