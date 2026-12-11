#!/bin/bash

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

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

# link_vscode <user dir relative to $HOME>: only when VS Code is installed
link_vscode() {
    [ -d "$HOME/$1" ] || return 0
    link "vscode/settings.json" "$1/settings.json"
    link "vscode/keybindings.json" "$1/keybindings.json"
}

case "$(uname -s)" in
    Darwin*)
        link ".config/alacritty/darwin" ".config/alacritty"
        link ".config/kitty"
        link ".config/ghostty"
        link ".config/nvim"
        link ".config/tmux"
        link ".vimrc"
        link_vscode "Library/Application Support/Code/User"
        ;;
    Linux*)
        link ".config/alacritty/linux" ".config/alacritty"
        link ".config/kitty"
        link ".config/ghostty"
        link ".config/nvim"
        link ".config/tmux"
        link ".vimrc"
        link_vscode ".config/Code/User"
        ;;
esac

git -C "$DOTFILES" config core.hooksPath .githooks
echo "Enabled git hooks"

echo "Done!"
