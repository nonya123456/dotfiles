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

Or as a [Codex plugin](https://developers.openai.com/codex/plugins/build) using the same `skills/` directory. Use a Codex CLI with `codex plugin add`. No dotfiles install script is needed.

```sh
codex plugin marketplace add nonya123456/dotfiles
codex plugin add dotfiles@nonya-dotfiles
codex plugin list
```

Start a new Codex session and try `$dotfiles:explain-diff` on a change. To update the GitHub install, run both commands and start a new session:

```sh
codex plugin marketplace upgrade nonya-dotfiles
codex plugin add dotfiles@nonya-dotfiles
```

To test unpublished changes instead, run these commands from the checkout. Keep the local marketplace directory in place. Codex caches the plugin root, so copy only the package files:

```sh
market=$(mktemp -d)
mkdir -p "$market/.agents/plugins"
cp .agents/plugins/marketplace.json "$market/.agents/plugins/"
cp -R plugin.json skills "$market/"
codex plugin marketplace add "$market"
codex plugin add dotfiles@nonya-dotfiles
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
