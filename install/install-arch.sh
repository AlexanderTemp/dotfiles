#!/usr/bin/env bash
set -euo pipefail

export LC_ALL=C.UTF-8
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

log() { printf '\n\033[1;34m==> %s\033[0m\n' "$1"; }

on_error() {
    local exit_code=$?
    printf '\n\033[1;31m✗ FAILED (line %s): %s\033[0m\n' "$1" "$2" >&2
    exit "$exit_code"
}
trap 'on_error "$LINENO" "$BASH_COMMAND"' ERR

pacman_install() {
    local missing
    missing=$(pacman -T "$@" 2>/dev/null || true)
    if [ -z "$missing" ]; then
        log "already satisfied: $*"
        return 0
    fi
    log "pacman: $missing"
    # shellcheck disable=SC2086
    sudo pacman -S --needed $missing
}

aur_install() {
    local pkg tmp
    for pkg in "$@"; do
        if pacman -Q "$pkg" &>/dev/null; then
            log "already installed (AUR): $pkg"
            continue
        fi
        log "AUR: $pkg"
        tmp=$(mktemp -d)
        git clone -q "https://aur.archlinux.org/$pkg.git" "$tmp/$pkg"
        (cd "$tmp/$pkg" && makepkg -si --needed --noconfirm)
        rm -rf "$tmp"
    done
}

log "Updating package databases and the system"
sudo pacman -Syu

if [ ! -d "/usr/lib/modules/$(uname -r)" ]; then
    printf '\n\033[1;33m⚠ The kernel was updated (running %s, no modules on disk) — reboot and run this script again.\033[0m\n' "$(uname -r)"
    printf 'The script is idempotent: anything already installed is skipped, so rebooting does not repeat work.\n'
    exit 0
fi

pacman_install git curl wget stow base-devel zip unzip pandoc xdg-utils hwinfo btop python

if pacman -Si paru &>/dev/null; then pacman_install paru; else aur_install paru-bin; fi

pacman_install fish starship zoxide fzf atuin ripgrep fd tmux

pacman_install net-tools lsof qpdf trivy ufw ncdu

pacman_install chromium clang cmake ninja gtk3 fontconfig pkgconf

pacman_install uv
if ! uv tool list 2>/dev/null | grep -q '^cli-chess '; then
    log "uv tool install cli-chess"
    uv tool install --force cli-chess
else
    log "cli-chess is already installed"
fi
"$(dirname "$0")/../scripts/.local/bin/cli-chess-tema" || true

if ! uv tool list 2>/dev/null | grep -q '^harlequin '; then
    log "uv tool install harlequin[postgres,mysql]"
    uv tool install --force 'harlequin[postgres,mysql]'
else
    log "harlequin is already installed"
fi

pacman_install swayfx waybar wmenu swayidle gtklock brightnessctl grim playerctl wlogout pamixer matugen swaync wl-clipboard cliphist slurp xdg-desktop-portal-wlr xdg-desktop-portal-gtk

pacman_install satty wiremix
pacman_install lazygit git-delta alacritty
pacman_install udisks2 udiskie

pacman_install fuzzel
mkdir -p "$HOME/.config/fuzzel"

pacman_install rofi rofi-calc
mkdir -p "$HOME/.config/rofi"

pacman_install awww python-build python-installer
aur_install matuwall-bin monique

pacman_install dbeaver
pacman_install docker docker-compose lazydocker

if ! systemctl is-enabled --quiet docker.service 2>/dev/null; then
    log "Enabling and starting docker.service"
    sudo systemctl enable --now docker.service
else
    log "docker.service is already enabled"
fi

if ! groups "$USER" | grep -qw docker; then
    log "Adding $USER to the docker group (log out and back in afterwards)"
    sudo usermod -aG docker "$USER"
else
    log "$USER is already in the docker group"
fi

aur_install luciole-git brave-bin

pacman_install yazi ffmpeg 7zip jq poppler resvg imagemagick chafa

pacman_install ttf-fantasque-nerd
pacman_install ttf-nerd-fonts-symbols-mono

if ! command -v cargo >/dev/null 2>&1; then
    log "Installing rustup"
    curl https://sh.rustup.rs -sSf | sh -s -- -y
    source "$HOME/.cargo/env"
else
    log "cargo is already installed, skipping rustup"
fi

if ! command -v eza >/dev/null 2>&1; then
    log "cargo install eza"
    cargo install eza
else
    log "eza is already installed"
fi

if ! command -v bookokrat >/dev/null 2>&1; then
    log "cargo install bookokrat --locked"
    cargo install bookokrat --locked
else
    log "bookokrat is already installed"
fi

pacman_install go

pacman_install openssl zlib xz bzip2 readline sqlite tk libffi

if [ ! -x "$HOME/.pyenv/bin/pyenv" ]; then
    log "Installing pyenv"
    curl -fsSL https://pyenv.run | bash
    if [ ! -x "$HOME/.pyenv/bin/pyenv" ]; then
        printf '\033[1;31mpyenv was not installed correctly (missing ~/.pyenv/bin/pyenv).\033[0m\n' >&2
        exit 1
    fi
else
    log "pyenv is already installed"
fi

if ! command -v kitty >/dev/null 2>&1 && [ ! -x "$HOME/.local/kitty.app/bin/kitty" ]; then
    log "Installing kitty"
    curl -fL https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin
    mkdir -p "$HOME/.local/bin" "$HOME/.local/share/applications"
    ln -sf "$HOME/.local/kitty.app/bin/kitty" "$HOME/.local/kitty.app/bin/kitten" "$HOME/.local/bin/"
    cp "$HOME/.local/kitty.app/share/applications/kitty.desktop" "$HOME/.local/share/applications/"
    cp "$HOME/.local/kitty.app/share/applications/kitty-open.desktop" "$HOME/.local/share/applications/"
    sed -i "s|Icon=kitty|Icon=$(readlink -f "$HOME")/.local/kitty.app/share/icons/hicolor/256x256/apps/kitty.png|g" "$HOME"/.local/share/applications/kitty*.desktop
    sed -i "s|Exec=kitty|Exec=$(readlink -f "$HOME")/.local/kitty.app/bin/kitty|g" "$HOME"/.local/share/applications/kitty*.desktop
    echo 'kitty.desktop' > "$HOME/.config/xdg-terminals.list"
    if [ ! -x "$HOME/.local/bin/kitty" ]; then
        printf '\033[1;31mkitty was not installed correctly (missing ~/.local/bin/kitty).\033[0m\n' >&2
        exit 1
    fi
else
    log "kitty is already installed"
fi

if [ ! -d "$HOME/.sdkman" ]; then
    log "Installing SDKMAN"
    curl -fsS "https://get.sdkman.io" | bash
else
    log "SDKMAN is already installed"
fi

if ! fish -c 'type -q fisher' >/dev/null 2>&1; then
    log "Installing fisher and fish plugins (jorgebucaran/nvm.fish, reitzig/sdkman-for-fish)"
    fish -c 'curl -fsSL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher'
    fish -c 'fisher install jorgebucaran/nvm.fish reitzig/sdkman-for-fish'
else
    log "fisher is already installed"
fi

if ! command -v claude >/dev/null 2>&1; then
    log "Installing Claude Code"
    curl -fsSL https://claude.ai/install.sh | bash
else
    log "Claude Code is already installed"
fi

if ! command -v opencode >/dev/null 2>&1 && [ ! -x "$HOME/.opencode/bin/opencode" ]; then
    log "Installing opencode"
    curl -fsSL https://opencode.ai/install | bash -s -- --no-modify-path
else
    log "opencode is already installed"
fi

pacman_install openai-codex

if ! command -v claudebar >/dev/null 2>&1; then
    log "Installing claudebar"
    claudebar_tmp=$(mktemp -d)
    git clone --depth 1 https://github.com/mryll/claudebar.git "$claudebar_tmp"
    make -C "$claudebar_tmp" install PREFIX="$HOME/.local"
    rm -rf "$claudebar_tmp"
else
    log "claudebar is already installed"
fi

log "Verifying installation"
any_check_failed=0
check() {
    if eval "$2" >/dev/null 2>&1; then
        printf '  \033[1;32m✓\033[0m %s\n' "$1"
    else
        printf '  \033[1;31m✗\033[0m %s\n' "$1"
        any_check_failed=1
    fi
}
check "pyenv"  '"$HOME/.pyenv/bin/pyenv" --version'
check "kitty"  '"$HOME/.local/bin/kitty" --version'
check "docker" 'command -v docker'
check "lazydocker" 'command -v lazydocker'
check "eza"    'command -v eza'
check "go"     'command -v go'
check "fisher" "fish -c 'type -q fisher'"
check "claude" 'command -v claude'
check "claudebar" 'command -v claudebar'
check "opencode" '"$HOME/.opencode/bin/opencode" --version'
check "codex"  'command -v codex'
check "SwayFX" 'pacman -Q swayfx'
check "rofi-calc" 'pacman -Q rofi-calc'
check "awww" 'command -v awww'
check "swaync" 'command -v swaync'
check "satty" 'command -v satty'
check "wiremix" 'command -v wiremix'
check "matuwall" 'command -v matuwall'
check "monique" 'command -v monique'
check "atuin" 'command -v atuin'
check "delta" 'command -v delta'
check "cliphist" 'command -v cliphist'
check "bookokrat (zen)" 'command -v bookokrat'
check "cli-chess" 'cli-chess --version'
check "harlequin" 'harlequin --version'
check "luciole" 'command -v luciole'
check "Brave" 'command -v brave'
check "Chromium" 'command -v chromium'
check "CMake" 'cmake --version'
check "Ninja" 'ninja --version'

if [ "$any_check_failed" -eq 1 ]; then
    printf '\n\033[1;31mSome tools are not working — check the logs above before considering the installation done.\033[0m\n'
fi

log "Linking dotfiles with stow"
STOW_PACKAGES=(fish nvim kitty alacritty starship tmux ideavim scripts sway waybar matuwall swaync wlogout matugen gtklock environment git lazygit)
cd "$(dirname "$0")/.."
for pkg in "${STOW_PACKAGES[@]}"; do
    while IFS= read -r -d '' src; do
        target="$HOME/${src#"$pkg"/}"
        if [ -e "$target" ] && [ ! -L "$target" ] && [ "$(realpath "$target")" != "$(realpath "$src")" ]; then
            rm -f "$target"
        fi
    done < <(find "$pkg" -type f -print0)
done
printf '  stow -R %s\n' "${STOW_PACKAGES[*]}"
stow -R "${STOW_PACKAGES[@]}"

log "Done. MANUAL steps left (this script does not do them):"
cat <<'EOF'
  - nvim (manual tarball, see README.md > "Commands")
  - claude (interactive OAuth login, first time): claude
  - opencode (provider login, first time): opencode auth login
  - codex (login, first time): codex login
  - atuin (import the existing fish history, once): atuin import fish
  - Flutter + Android Studio and adas-cli: see install/README.md

  - initial theme (sway/swaync/waybar/fuzzel/rofi): inside sway, Super+Shift+w (matuwall) and pick a wallpaper
  - initial theme (kitty): kitty +kitten themes kanagawabones
  - monitors + workspaces (main screen, waybar): inside sway, Super+Shift+o (monique), see MONIQUE.md
EOF
