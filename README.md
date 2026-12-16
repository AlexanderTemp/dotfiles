<h1 style="text-align: center;">🤠 My personal dotfiles customization</h1>
<p align="center">
  <img src="https://img.shields.io/badge/CachyOS%2FArch-1793D1?style=for-the-badge&logo=archlinux&logoColor=white"/>
  <img src="https://img.shields.io/badge/sway-Wayland-blue?style=for-the-badge&logo=wayland&logoColor=white"/>
</p>

![](./assets/dotfiles-img-5.png)
![](./assets/dotfiles-img-4.png)

---

## 🔧 Installation

Arch/CachyOS + sway only ([SSH keygen](https://docs.github.com/en/authentication/connecting-to-github-with-ssh) first when cloning over SSH).

```bash
git clone git@github.com:AlexanderTemp/dotfiles.git ~/dotfiles   # SSH, with a key already added — to push changes
# git clone https://github.com/AlexanderTemp/dotfiles.git ~/dotfiles  # HTTPS — read only, no key

cd ~/dotfiles/install
./install-arch.sh   # idempotent — installs everything except nvim and applies stow (the repo overwrites any conflicting file)

# initial theme: inside sway, Super+Shift+w

# initial kitty theme (not stored in the repo either)
kitty +kitten themes kanagawabones
```

## Commands

```bash
# nvim: the only manual step
sudo rm -rf /opt/nvim-***-x86_64
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
```

`stow <package>` installs a single package, `stow -D <package>` removes it. **Never `stow .`** — it breaks the paths (`~/fish` instead of `~/.config/fish`).

## 📦 Structure

Each folder is a [stow](https://www.gnu.org/software/stow/) package: the path inside is the same one it gets under `$HOME`, so each one can be installed or updated without touching the rest.

```
dotfiles/
├── fish/        -> ~/.config/fish
├── nvim/        -> ~/.config/nvim
├── kitty/       -> ~/.config/kitty
├── alacritty/   -> ~/.config/alacritty
├── starship/    -> ~/.config/starship.toml
├── sway/        -> ~/.config/sway
├── waybar/      -> ~/.config/waybar
├── matuwall/    -> ~/.config/matuwall
├── swaync/      -> ~/.config/swaync
├── wlogout/     -> ~/.config/wlogout
├── matugen/     -> ~/.config/matugen
├── gtklock/     -> ~/.config/gtklock
├── tmux/        -> ~/.tmux, ~/.tmux.conf
├── ideavim/     -> ~/.ideavimrc
├── environment/ -> ~/.config/environment.d
├── git/         -> ~/.gitconfig, ~/.git-hooks
├── lazygit/     -> ~/.config/lazygit
├── claude/      -> ~/.claude/CLAUDE.md, ~/.claude/settings.json
└── scripts/     -> ~/docker-ps-visual.sh, ~/.local/bin/*
```

`claude/` only tracks `CLAUDE.md` (global rules) and `settings.json` (plugins, marketplaces, theme); plugins such as ponytail auto-install on first launch from `enabledPlugins` + `extraKnownMarketplaces`. Third-party skills are not vendored: install them with `npx -y skills add emilkowalski/skills -g -a claude-code -s '*' -y`. Everything else under `~/.claude` (credentials, `projects/`, history, cache, `skills/synced/`) is machine-local and gitignored by whitelist. Never commit `autoMode` or other work-specific settings: the repo is public.

`wallpapers/` and `install/` are not stow packages: the first is referenced by direct path, the second holds one-time bootstrap scripts (see above). `wallpapers/` only tracks `higuruma-jujutsu-kaisen.png` and `jeep-montana-vivo.jpeg`; everything else is ignored. Wallpaper: matuwall + awww (`$mod+Shift+w`). Displays: monique (`$mod+Shift+o`), set it up after installing: see [MONIQUE.md](MONIQUE.md).

`fuzzel/` and `rofi/` are not packages either: they have no source of their own, matugen fully writes `~/.config/fuzzel/fuzzel.ini` and `~/.config/rofi/calc.rasi` (along with `sway/config.d/colors`, `swaync/colors.css`, `waybar/calendar.jsonc` and `matugen/colors.css`). rofi is only used for the calculator (`$mod+c`); the launcher is fuzzel. The sway/swaync/matugen color files are in `.gitignore` on purpose — they change with every wallpaper, so tracking them caused conflicts on every `git pull`.

Same reason for `kitty/.config/kitty/current-theme.conf` (written by matugen) and `past-current-theme.conf`: also in `.gitignore`, never a source.

## 🧰 Tools

The full list (with the reason for each package) lives in [`install/install-arch.sh`](install/install-arch.sh) — it is the single source of truth, so there are no two lists drifting apart. Here only what pacman does **not** install or what needs a note:

| Tool | Note |
|---|---|
| [nvim](https://neovim.io/) + [LazyVim](https://www.lazyvim.org/) | manual, via tarball (see Commands) |
| [pyenv](https://github.com/pyenv/pyenv) | Python version manager |
| [SDKMAN!](https://sdkman.io/) | JVM version manager (Java/Kotlin/Gradle) |
| [nvm.fish](https://github.com/jorgebucaran/nvm.fish) | Node version manager, fisher plugin |
| [rustup](https://rustup.rs/) + [eza](https://github.com/eza-community/eza) | eza comes from `cargo install`, not pacman |
| [Bookokrat](https://github.com/bugzmanov/bookokrat) | EPUB/PDF/DJVU reader, installed with Cargo; short `zen` command in fish |
| [atuin](https://atuin.sh/) | shell history with context, replaces the fzf `Ctrl+R` in fish; local only (no sync unless `atuin login`) |
| [Harlequin](https://harlequin.sh/) | SQL IDE for the terminal (instead of DBeaver), installed with `uv tool install 'harlequin[postgres,mysql]'`; DuckDB and SQLite are built in |
| [cli-chess](https://github.com/trevorbayless/cli-chess) | terminal chess, installed in an isolated environment with `uv tool install cli-chess` |
| Flutter + Android Studio | manual SDK/IDE install; fish paths and restore steps in [`install/README.md`](install/README.md) |
| [.NET SDK](https://dotnet.microsoft.com/) / [bun](https://bun.sh/) | manual — `$DOTNET_ROOT`/`$BUN_INSTALL` are already in `config.fish` for when they get installed |
| [opencode](https://opencode.ai/) | coding agent, official installer in `~/.opencode/bin` (manual login: `opencode auth login`) |
| [claudebar](https://github.com/mryll/claudebar) | Claude plan usage in waybar, built from source |
| [luciole](https://aur.archlinux.org/packages/luciole-git) / [Brave](https://brave.com/) | Wayland file manager (alternative to yazi) and secondary browser (`Super+g`), from the AUR (`aur_install`) |
| [matuwall](https://github.com/naurissteins/Matuwall) / [monique](https://github.com/ToRvaLDz/monique) | wallpaper carousel and display configurator, from the AUR (`aur_install`) |
| [delta](https://github.com/dandavison/delta) | pager for `git diff`/`git log` and lazygit diffs; `.gitconfig` falls back to `less` when it is not installed |
| coinwatch (`waybar/scripts/coinwatch.py`) | crypto prices in waybar, own script |
| [tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect) | vendored in `tmux/.tmux/plugins/`, not via TPM |

The calculator (`rofi-calc`, `$mod+c`) is already in the installer and the shortcuts. Frequently used tools from the shell history (`netstat`, `lsof`, `qpdf`, `trivy`, `ufw`, `ncdu`) are installed too; private commands, credentials and firewall rules are not stored in the repo.

## 🧭 Usage

- Keybindings and aliases: [SHORTCUTS.md](SHORTCUTS.md) (also `Super+F1`).
- Git aliases to import: [GIT-ALIAS.md](GIT-ALIAS.md).
