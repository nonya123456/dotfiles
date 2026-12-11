# dotfiles

Personal configuration files for macOS and Linux.

## Install

```sh
git clone https://github.com/nonya123456/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh
```

The install script symlinks configs into `$HOME`, backing up any existing file it would replace. If VS Code is installed, it also links `vscode/settings.json` and `vscode/keybindings.json` into VS Code's user folder.

## Skills

Install the skills in `skills/` as a Claude Code plugin:

```sh
claude plugin marketplace add nonya123456/dotfiles
claude plugin install dotfiles@nonya-dotfiles
```

For auto-update: `/plugin` → Marketplaces → `nonya-dotfiles` → Enable auto-update.

Or as an [Antigravity](https://antigravity.google/docs/plugins) plugin:

```sh
agy plugin install https://github.com/nonya123456/dotfiles
```

Or with [`skills`](https://github.com/vercel-labs/skills):

```sh
npx skills add nonya123456/dotfiles -g
```

## Dependencies

- [JetBrains Mono](https://www.jetbrains.com/lp/mono/) — font for Alacritty, kitty, Ghostty and VS Code

### Git hooks

- [`gitleaks`](https://github.com/gitleaks/gitleaks) — required by the pre-commit hook (secret scan + no machine paths in `skills/`)

### Neovim

- [`tree-sitter`](https://github.com/tree-sitter/tree-sitter) CLI
- [`ripgrep`](https://github.com/BurntSushi/ripgrep) — Telescope's grep pickers
- `make` — builds telescope-fzf-native and LuaSnip's regex support
- Node.js/npm, Go and Python 3 — Mason installs `typescript-language-server` and `vue-language-server` with npm, `gopls` with Go, and `cmakelang` with pip

### GDScript (optional)

- [GDScript-formatter](https://github.com/GDQuest/GDScript-formatter) — install and add to `$PATH` for format-on-save in `.gd` files
- Godot must be running with the project open for LSP features (connects to `localhost:6005`)

### Skills

- [`clang-format`](https://clang.llvm.org/docs/ClangFormat.html) — `format-glsl`
- [GDScript-formatter](https://github.com/GDQuest/GDScript-formatter) — `format-gdscript`
- Godot 4 editor build — `godot-cli`
- Xcode Command Line Tools (`swift`) — `bevy-run`'s window screenshots (macOS)
