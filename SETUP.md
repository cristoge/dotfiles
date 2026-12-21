# Setup & Packages

Declarative list of everything needed to set up this dotfiles environment on a new machine (macOS or Linux).

Instead of maintaining OS-specific install scripts, keep this file as the single source of truth — install items manually with your package manager or ask an AI agent to read this file and install what is missing for your current OS.

## Core CLI & Shell

- `git` — version control
- `stow` — symlink dotfile packages into `$HOME`
- `zsh` — shell
- `starship` — prompt
- `zoxide` — smart `cd`
- `fzf` — fuzzy finder
- `ripgrep` — fast text search
- `fd` — fast file finder (`fd-find` on Debian/Fedora)
- `eza` — modern `ls` (used by the `ls` alias in `zsh/.aliases.zsh`)
- `lazygit` — Git TUI (aliased to `lz`)
- `mise` — runtime and CLI version manager
- `thefuck` — command correction (optional, auto-detected in `.zshrc`)
- `luarocks` — Lua package manager (used by Neovim plugins)
- `wl-clipboard` — Wayland clipboard support (Linux Wayland only)

## Zsh Plugins

Loaded automatically by `zsh/.plugins.zsh` from `~/.zsh/`, `/usr/share/zsh/plugins/`, or `/opt/homebrew/share/`:

- `zsh-autosuggestions`
- `zsh-syntax-highlighting`

## Editors & Terminal

- `neovim` — LazyVim configuration
- `zed` — GUI editor (Vim mode)
- `ghostty` — terminal with custom themes and cursor shaders (or `rex` on macOS)

## Fonts

- `GeistMono Nerd Font` — Zed (editor, UI, and terminal)
- `Maple Mono` — Ghostty
- `Noto Color Emoji` — emoji fallback on Linux (`Apple Color Emoji` is built-in on macOS)

## Runtimes (managed by `mise`)

Configured in `mise/.config/mise/config.toml` and installed with `mise install`:

- `node` (24)
- `python` (3.15)
- `go` (1.27)
- `terraform` (1.17)
- `pnpm` (latest)
- `uv` (latest)
- `aws-cli` (latest)

## AI Tools (optional)

Install whichever ones you use on the machine:

- `pi` — configured with `npm:gentle-pi` in `pi/.pi/agent/settings.json`
- `antigravity-cli` — Poimandres theme in `antigravity/.gemini/antigravity-cli/themes/`
- `claude-code`
- `codex`
- `opencode` (aliased to `op`)
- `t3-code` — custom themes in `t3/themes/` (`poimandres.json`, `vague.json`)

## Post-Install Steps

1. Link only the Stow packages you want from `~/dotfiles`:

   ```bash
   stow zsh nvim starship zed mise
   # Optional:
   stow ghostty pi antigravity
   ```

   Back up or remove conflicting files in `$HOME` first — Stow will not overwrite them.

2. Install configured runtimes:

   ```bash
   mise install
   ```

3. Optional extras:
   - Create `~/.secrets` for local tokens/env vars (sourced by `.zshrc` if present, never committed).
   - If using T3 Code, import or copy `t3/themes/poimandres.json` or `t3/themes/vague.json`.

## Notes for AI Agents

When asked to bootstrap a machine using this file:
- Detect the OS/distro and use its native package manager (`brew`, `pacman`/AUR, `dnf`, `apt`, etc.).
- Check what is already installed before installing packages.
- Do not overwrite existing user configs when running `stow`; ask or back up conflicts first.
- Skip optional AI tools unless requested.
