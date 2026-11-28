# install/

Bootstrap scripts for a clean install. **This is not a stow package**
— never run `stow install`; this directory runs straight from the repo and
must not be symlinked into `$HOME`.

- `install-arch.sh`: installs via `pacman` (+ a few curl installers and AUR
  packages) everything these dotfiles need on Arch/CachyOS — the only
  supported system. It also installs Bookokrat through Cargo and cli-chess through
  `uv tool`. nvim, Flutter/Android Studio and adas-cli have manual steps.

SSH prerequisite: see the root `README.md`, Installation section.

If something fails, the script stops right there (`set -euo pipefail` + trap on
`ERR`) with the exact line — it is idempotent, so just fix the issue and run it
again.

## Reading and chess

The bootstrap installs `bookokrat` with `cargo install bookokrat --locked` and its native PDF/DJVU dependencies. After applying `stow -R fish`:

```fish
zen
zen "path/my book.epub"
zen "path/my book.epub" --zen-mode
cli-chess
```

`zen` is a fish function that passes the arguments to the reader; it does not change Bookokrat's preferences. For PDF/DJVU graphics use kitty or another compatible terminal. Reading history, books and annotations stay as local data.

`cli-chess` is installed per user, without `sudo pip` or `--break-system-packages`. Maintenance:

```bash
uv tool upgrade cli-chess
uv tool uninstall cli-chess
```

`cli-chess-tema` (`scripts` package) sets coordinates, material and 24-bit color in `config.ini`.

Lichess access is optional and configured in the user's local environment, without storing tokens in the dotfiles.

## Flutter and Android Studio

Reference state of this machine: Flutter 3.47.7 / Dart 3.13.5, Android Studio in `/opt/android-studio`, Android SDK in `~/Android/Sdk`. IDE plugins are Flutter 97.0.0 and Dart 510.0.0. These are the verified versions, not versions to pin on a future install.

`fish/.config/fish/conf.d/flutter.fish` keeps:

- `FLUTTER_ROOT=$HOME/.local/share/flutter` and its `bin` in PATH.
- `ANDROID_HOME` and `ANDROID_SDK_ROOT` pointing to `~/Android/Sdk`.
- `platform-tools` and `cmdline-tools/latest/bin` in PATH.
- `CHROME_EXECUTABLE=/usr/bin/chromium` for Flutter web.

On a new machine, after the bootstrap:

1. Install stable Flutter, for example with Git (only if that folder does not exist yet):

   ```bash
   mkdir -p "$HOME/.local/share"
   git clone --depth 1 --branch stable https://github.com/flutter/flutter.git "$HOME/.local/share/flutter"
   ```

2. Install Android Studio from its official distribution into `/opt/android-studio`, and the **Flutter** and **Dart** plugins from the IDE. Pick `~/.local/share/flutter` as the Flutter SDK, without appending `/bin`.
3. In SDK Manager install Android SDK Platform, Build-Tools, Platform-Tools and **Android SDK Command-line Tools (latest)** into `~/Android/Sdk`. Add Emulator and a system image when a virtual device is needed.
4. Apply `stow -R fish`, open a new terminal and link Flutter with the SDK and the IDE:

   ```fish
   flutter config --android-studio-dir /opt/android-studio --android-sdk "$HOME/Android/Sdk"
   flutter config --jdk-dir /path/to/a/compatible-jdk
   flutter doctor --android-licenses
   flutter doctor -v
   flutter devices
   ```

   This machine uses `~/.jdks/jbr-21.0.11`, already installed: JDK 21 also works with Gradle projects older than the JDK 25 bundled with current Android Studio. The path and version must exist and be compatible with the project's Gradle; the bootstrap does not install that JDK.

The installer does add the desktop/web dependencies (`clang`, `cmake`, `ninja`, `gtk3`, `pkgconf`, Chromium). Here CMake and Ninja were already installed with `uv tool`; a clean install uses the Arch packages.

Personal IDE preferences, SDKs, emulators, signing keys and credentials are not copied to the repository. Current verification: `flutter doctor` with no issues and the Flutter base compiled for Linux. A physical Android device needs USB debugging enabled and the computer authorized on the phone.

## Tools found in the shell history

Command names and usage frequency were reviewed, without copying the history or its arguments into the repository:

| Usage | How it is restored |
|---|---|
| `netstat` | `net-tools` package in the bootstrap |
| `lsof` | `lsof` package in the bootstrap |
| `qpdf` | `qpdf` package in the bootstrap |
| `trivy` | `trivy` package in the bootstrap |
| `ncdu` | `ncdu` package in the bootstrap (interactive disk usage) |
| `ufw` | `ufw` package; rules and activation are manual per machine |
| `adas-cli` | personal binary in `~/.local/bin/adas-cli`; reinstall from its original distribution and repeat its config/login |

`adas-cli` shows up often, but it is not a pacman package and no source installer was found in the dotfiles. Its completion already loads conditionally from `~/.adas-cli/.adas-cli-completion-fish`. Do not copy `~/.adas-cli`: it holds credentials and service state.

The calculator was already covered: `rofi` + `rofi-calc`, the `calc-menu` script, a Matugen-generated theme and the `$mod+c` shortcut in sway.
