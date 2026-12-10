# Nord Neovim configuration for macOS + Kitty

A fresh, modular Neovim configuration inspired by the supplied Zed settings.
It uses Nord colors, transparent editor backgrounds (Kitty supplies the actual
transparency/blur), JetBrainsMono Nerd Font, Fish as the shell, native LSP,
completion, project navigation, Git, debugging, Swift tasks, and local Ollama
through Avante.

## Requirements

- Neovim 0.12+ (required by the current nvim-treesitter main branch)
- macOS with Homebrew
- Git, `make`, `ripgrep`, `fd`, `jq`
- Kitty with JetBrainsMono Nerd Font Mono installed
- Fish at `/opt/homebrew/bin/fish`
- Ollama running locally at `http://127.0.0.1:11434`
- The model `qwen3.5:4b-mlx` available in Ollama

Recommended dependencies:

```sh
brew install neovim git ripgrep fd jq make lazygit stylua prettierd black isort shfmt clang-format swiftformat tree-sitter-cli
```

Install language servers through Mason on first launch. `sourcekit-lsp` should
be provided by your Swift toolchain/Xcode installation. Java uses the JDTLS
package installed by Mason and the Homebrew OpenJDK path configured in
`lua/plugins/lsp.lua`.

## Install safely

Back up your current configuration first:

```sh
mv ~/.config/nvim ~/.config/nvim.backup.$(date +%Y%m%d-%H%M%S)
```

Unzip this archive, then copy the contents of its `nvim` directory to
`~/.config/nvim`. The archive contains the config directory as `nvim/`.

Start Neovim:

```sh
nvim
```

Lazy.nvim bootstraps itself and installs plugins. Then run:

```vim
:checkhealth
:Mason
:TSUpdate
```

## Main keymaps

Leader is Space.

| Shortcut | Action |
|---|---|
| Ctrl+Shift+B | Run `swift build` in the nearest Swift package |
| Ctrl+Shift+R | Run `swift run` in the nearest Swift package |
| Ctrl+Shift+I | Indent current line / visual selection |
| Ctrl+Shift+N | New empty buffer |
| Space+A A | Ask local Ollama via Avante |
| Space+A T | Toggle Avante panel |
| Space+A E | AI edit selection |
| Space+E | Toggle Neo-tree |
| Space+F F | Find files |
| Space+F G | Search project text |
| Space+G G | Lazygit |
| Space+C A | LSP code action |
| Space+R N | Rename symbol |
| Space+C F | Format current buffer |
| F5 / F10 / F11 / F12 | Debug continue / step over / into / out |

**Modified Control keys:** Ctrl+Shift combinations depend on Kitty's keyboard
protocol support and the installed Neovim version. If a mapping is not detected,
run `:verbose nmap <C-S-b>` and test Kitty's key reporting before changing the
mapping. The Space leader alternatives can be added if needed.

## Notes and limitations

- The editor background is transparent (`bg=none`). Set Kitty's background
  opacity/blur in Kitty itself; Neovim cannot create macOS window blur.
- Markdown auto-format-on-save is intentionally disabled, matching the prior
  preference. LSP and diagnostics can still work in Markdown if configured.
- Swift build/run shortcuts require a `Package.swift` in the current directory
  or a parent directory.
- Swift formatting uses `swiftformat` if installed.
- Swift debugging requires `lldb-dap` from Xcode/Command Line Tools. The config
  attempts to find it with `xcrun -f lldb-dap`.
- Avante is configured for local Ollama only. It does not use OmniRoute or any
  cloud API. Agentic tool-calling depends on the model's Ollama capabilities;
  if `qwen3.5:4b-mlx` cannot use tools reliably, use Avante chat/edit mode or a
  local model with stronger tool-call support.
- Java runtime path is set to `/opt/homebrew/opt/openjdk`, matching the supplied
  Zed settings. Change `JavaSE-25` in `lua/plugins/lsp.lua` if your installed
  JDK major version differs.

## Useful commands

```sh
nvim --version
ollama list
ollama show qwen3.5:4b-mlx
```
