# Shortcuts

Reference for every keybinding, alias and function configured in this dotfiles repo. It is not symlinked (see `.stow-local-ignore`), but the `atajos` script reads its tables to build the searchable menu (`$mod+F1` in sway, or `atajos` in the terminal). Update it by hand when configs change.

## sway (`sway/.config/sway/config.d/keybinds`)

`$mod` is **Super**. Directions: `h/j/k/l` or arrow keys.

| Shortcut | Action |
|---|---|
| `Super+F1` | this shortcuts menu |
| `Super+Return` | terminal (kitty) |
| `Super+d` | app launcher / run programs (fuzzel) |
| `Super+x` | browser (firefox) |
| `Super+g` | browser (brave) |
| `Super+c` | calculator (calc-menu) |
| `Super+p` | clipboard history / paste history (cliphist) |
| `Super+o` | audio mixer: global sound output (`d`), volume, speakers / headphones (wiremix) |
| `Super+Shift+q` / `Alt+F4` | close / kill window |
| `Super+Shift+c` | reload sway config |
| `Super+Escape` | power menu: shutdown, reboot, logout, suspend (wlogout) |
| `Super+i` | lock screen / lockscreen (gtklock) |
| `Super+Shift+w` | change wallpaper / background image (matuwall picks, awww draws) |
| `Super+Shift+m` | move window to the other screen / monitor (main ↔ secondary display) |
| `Super+Shift+o` | set main screen / primary display, monitor layout and workspaces (monique) |
| `Super+h/j/k` / arrows | move focus between windows (right only with `Super+→`) |
| `Super+Shift+h/j/k/l` | move window |
| `Super+1..0` | go to workspace 1..10 |
| `Super+Shift+1..0` | send window to workspace 1..10 |
| `Super+b` / `Super+v` | next window opens beside / below |
| `Super+s` / `Super+w` / `Super+e` | stacked / tabbed layout / toggle split |
| `Super+f` | maximize / restore window (hides the bar) |
| `Super+Shift+f` | fullscreen |
| `Super+Shift+Space` | toggle floating window |
| `Super+Space` | toggle focus between floating and tiled |
| `Super+a` | focus parent container |
| `Super+Shift+-` / `Super+-` | send to scratchpad / show scratchpad |
| `Super+r` | resize mode (h/j/k/l, Enter or Esc to exit) |
| `Super+drag` | move floating window (right click resizes) |
| `Print` | screenshot / capture a region with annotation (satty) |
| `Super+n` | notification center / notifications panel (swaync) |
| `Shift+Print` | screenshot / capture a region to clipboard |

## waybar (`waybar/.config/waybar/config.jsonc`)

| Shortcut | Action |
|---|---|
| click on the song title | play / pause |
| drag the volume slider | change volume |
| click on the bell | open notification center (swaync) |
| right click on the bell | toggle do not disturb |
| click on the volume | mute / unmute |
| right click on the volume | audio mixer (wiremix) |
| scroll over the clock | change calendar month |
| right click on the clock | back to current month |
| click on the crypto prices | search, add, hide or remove coins, or open their Binance chart |

## fzf in fish (`fish/.config/fish/config.fish`)

| Shortcut | Action |
|---|---|
| `Ctrl+T` | find a file and paste its path into the current line |
| `Ctrl+R` | search the whole command history (atuin: full-screen, with directory, duration and exit status; `Tab` edits, `Enter` runs) |
| `Alt+C` | find a directory and cd into it |

## fish (`fish/.config/fish/conf.d/aliases.fish`)

| Command | Equivalent | Description |
|---|---|---|
| `cpwd` | `printf $PWD \| wl-copy` | copy the current directory to the clipboard |
| `g` | `git` | short alias |
| `ga` | `git add .` | stage everything |
| `gac <message>` | `git add . && git commit -m "<message>"` | stage + commit in one step |
| `claude`, `cl` | `claude` | opens Claude Code without the folder trust dialog |
| `d` | `docker` | short alias |
| `x` | `exit` | exit the shell |
| `ii` | `npm install` | |
| `dev` | `npm run dev` | |
| `v`, `nv` | `nvim` | open editor |
| `zen [file] [options]` | `bookokrat` | EPUB/PDF/DJVU reader; without a file it opens the library |
| `cli-chess` | `cli-chess` | terminal chess, installed with `uv tool` |
| `rgf` | `rg --files \| rg` | filter the file list with ripgrep |
| `ff` | `fzf --preview 'bat ...'` | interactive file finder with content preview |
| `eff` | `nvim (ff)` | find a file with fzf and open it in nvim |
| `open <file>` | `xdg-open` in background | open with the default app without blocking the terminal |
| `fip <host> <ports>` | `ssh -f -N -L p:localhost:p host` | SSH tunnel: forward server ports to localhost |
| `lip` | `pgrep -af "ssh.*-L"` | list active SSH tunnels |
| `dip <ports>` | `pkill -f "ssh.*-L p:..."` | close SSH tunnels |
| `..` / `...` / `....` | `cd ..` / `cd ../..` / `cd ../../..` | go up 1, 2 or 3 directories |
| `atajos` | `fzf` over SHORTCUTS.md | search every shortcut and command |
| `ls`, `lf` | `eza --group-directories-first --icons --git` | normal listing (falls back to native `ls` without `eza`) |
| `la` | `eza -lah --group-directories-first --icons --git` | detailed listing + hidden (fallback `ls -lah --color=auto`) |
| `ll` | `eza -lh --group-directories-first --icons --git` | detailed listing (fallback `ls -lh --color=auto`) |
| `qw [n=10]` | `eza -lah --sort=modified --reverse --icons=always --color=always --git \| head -n $n` | last *n* modified files (fallback `ls -laht --color=always \| head -n $n`) |
| `dps` | `~/docker-ps-visual.sh` | running containers, detailed view |
| `dpr` | `~/docker-ps-visual.sh -r` | summary grouped by state |
| `dpa` | `~/docker-ps-visual.sh -a` | includes stopped containers |
| `dpar` | `~/docker-ps-visual.sh -a -r` | summary + stopped |
| `t` | `tmux` | |
| `tn <name>` | `tmux new -s <name>` | new named tmux session |
| `tw <name>` | `tmux new-window -n <name>` | new named tmux window |

`cd` is replaced by `zoxide init fish --cmd cd` (when `zoxide` is installed): it learns frequent directories and adds `cdi` (interactive fzf picker) and an improved `cd -`. Without `zoxide`, `cd` stays as fish's native one.

`zen` lives in `fish/.config/fish/functions/zen.fish`: fish autoloads it and passes every argument to Bookokrat, including names with spaces. To open a book without panels: `zen "my book.epub" --zen-mode`. Reader help is in `zen --help` and `?` inside the app; kitty is recommended for PDF/DJVU.

`mdpreview file.md` converts Markdown with Pandoc and opens the HTML view in the browser.

## tmux (`tmux/.tmux.conf`)

Prefix: **`Ctrl-a`** (the default `Ctrl-b` is disabled).

| Shortcut | Action |
|---|---|
| `prefix r` | reload config (with confirmation message) |
| `prefix Ctrl-n` | prompt for a name and create a new session |
| `prefix Ctrl-j` | fzf popup with the session list, switch to the chosen one |
| `prefix s` | horizontal split (in the current pane's directory) |
| `prefix c` | vertical split (in the current pane's directory) |
| `prefix v` | new window (in the current pane's directory) |
| `prefix x` | copy-mode (vi) |
| `y` / mouse drag (in copy-mode) | copy selection to clipboard (`wl-copy`) |
| `prefix h/j/k/l` | navigate between panes (vim style) |
| `prefix Alt-s` | tmux-resurrect: save "last" snapshot |
| `prefix Alt-r` | tmux-resurrect: restore the last saved session |
| `prefix S` | save a **named** layout (`save-named.sh`) → `~/.tmux/resurrect/named/<name>.txt` |
| `prefix L` | fzf popup to load a named layout (`load-named.sh`) |
| `prefix Space` | tmux-which-key: actions menu; `m` opens "My shortcuts" (defined in `tmux/.tmux/plugins/tmux-which-key/config.yaml`) |
| `prefix p` | tmux-floax: show/hide floating pane |
| `prefix P` | tmux-floax: floating pane menu (size, fullscreen, embed) |

Vendored plugins in `tmux/.tmux/plugins/`: `tpm`, `tmux-sensible`, `vim-tmux-navigator`, `rose-pine`, `tmux-resurrect`, `tmux-which-key`, `tmux-floax`.

## nvim (`nvim/.config/nvim/`)

LazyVim base. Leader: **`<Space>`**.

| Shortcut | Action |
|---|---|
| `<leader>wj` | horizontal split |
| `<leader>wl` | vertical split |
| `<leader>wc` | close current window |
| `<C-h>/<C-j>/<C-k>/<C-l>` | move focus between splits |
| `<C-d>/<C-u>/<C-f>/<C-b>` | centered scroll (`zz`) |
| `<leader>q` | close buffer (snacks.bufdelete) |
| `x` | delete char without touching the clipboard |
| `<leader>p` / `<leader>P` | paste the last `y` yank after / before (ignores deletes) |
| `<leader>Qq` / `<leader>Qs` / `<leader>Ql` / `<leader>QS` / `<leader>Qd` | quit all / restore session / restore last session / select session / stop saving session (LazyVim's `<leader>q` group, moved to `Q`) |
| `<leader>fP` | open the nearest project file (`package.json`, `build.gradle(.kts)`, `pom.xml`, `Cargo.toml`) in a float; `q`/`Esc` closes |
| `<leader>gvo` / `<leader>gvh` / `<leader>gvH` | CodeDiff: changes / current file history / repo history (tree explorer with `+N -N` per file, compact view folding unchanged code; `q` closes, `]c`/`[c` hunks, `gc` toggles compact, `g?` help) |
| `dho` / `dht` / `dha` / `dhb` | inside a CodeDiff conflict: keep ours / theirs / both / base (uppercase = whole file) |
| `<leader>yf` | copy git-relative path + line (`path#L10`; in visual mode the range `path#L10-25`) |
| `<leader>yp` | same as `<leader>yf` but absolute path |
| `<leader>yc` (visual) | copy selection as a Markdown code block headed by `path#L10-25` |
| `<leader>gB` | blame the whole buffer (gitsigns); inside the panel `s` shows the commit's changes, `d` diffs it in a tab, `<CR>` opens the menu |
| `<leader>gd` | toggle diff overlay (mini.diff, `git diff` style: old lines above the new ones) |
| `<leader>go` | open the file as it was in the commit that last touched the current line (new tab) |
| `<leader>?` | which-key popup |
| `zk` / `Zk` (n/x/o) | flash.jump / flash.treesitter (replaces native `s`/`S`) |
| `<leader>n` | open Yazi (file manager) at the current file |
| `<leader>cw` | open Yazi in nvim's cwd |
| `<C-Up>` | toggle last Yazi session |
| `<leader>mdn` / `<leader>mds` | Markdown preview start/stop |
| `<leader>jk` | Telescope find_files (hidden files included, respects `.gitignore`) |
| `<leader>fg` | Telescope live_grep |
| `<leader>fd` | Telescope diagnostics |
| `<leader>ds` | LSP document symbols |
| `<leader>ws` | LSP workspace symbols |
| `<leader>fz` | Telescope zoxide list |
| `<leader>fv` | Telescope help_tags |
| `<leader>fp` | Telescope builtin picker list |
| `<leader>oo` / `:Ronin` | ronin-code.nvim: home screen (new problem, my problems, guides, problems folder) |
| `<leader>on` | ronin-code.nvim: pick a language, paste a Codeforces/LeetCode link (empty = blank file; Codeforces: copy the opened page and press Enter), open the solution with a terminal on the right |
| `<leader>or` | ronin-code.nvim: save and run the test cases in that terminal (`ronin-run <file>` does the same by hand) |
| `<leader>og` | ronin-code.nvim: floating syntax guide of the current language (type to filter, `Tab` enters it, `Ctrl-e` edits, `Esc` closes) |

Note: `lua/custom/custom.lua` implements "cowboy mode" — it warns when `h j k l + - e w b` are spammed without a count prefix. `lua/plugins/example.lua` is disabled (`if true then return {} end`) and never loads.

## kitty (`kitty/.config/kitty/kitty.conf`)

No custom keybindings — kitty defaults. Only visual settings were changed (`font_size`, `cursor_shape`, `background_opacity`, etc.) plus `allow_remote_control yes` (enables the socket used by `toggle-kitty`).

## ideavim (`ideavim/.ideavimrc`)

Leader: **`<Space>`**.

| Shortcut | Action |
|---|---|
| `<leader>w` | save |
| `<leader>q` | quit |
| `jk` (insert) | `<Esc>` |
| `<C-h>/<C-j>/<C-k>/<C-l>` | navigate splits |
| `<leader>sv` | vertical split |
| `<leader>sh` | horizontal split |
| `<leader>su` | remove split |
| `<leader>ff` | Goto File |
| `<leader>fg` | Find in Path |
| `<leader>rn` | Rename Element |
| `<leader>ca` | Show Intention Actions |
| `gd` | Goto Declaration |
| `gr` | Find Usages |
| `<leader>f` | flash.search |

Plugins: `surround`, `quickscope` (their own default mappings, not listed).

## scripts (`scripts/`)

| Script | Usage |
|---|---|
| `docker-ps-visual.sh` | Docker containers in colored ASCII boxes. `-a` includes stopped ones, `-r` summary mode grouped by state. Used by the fish aliases `dps`/`dpr`/`dpa`/`dpar`. |
| `atajos` | searchable menu with every table in this file and the aliases in `GIT-ALIAS.md`. In a terminal it opens fzf; otherwise it prints the list (sway pipes it to fuzzel with `$mod+F1`). |
| `calc-menu` | live calculator (rofi-calc, qalc engine): `2^10`, `20% of 150`, `5 km to miles`, `100 USD to EUR`. Enter copies the result to the clipboard. Bound to `$mod+c` in sway. |
| `maximize` | window alone on its own workspace, without waybar; repeat to send it back. `$mod+f`. |
| `waybar-primary` | shows waybar only on the main screen / primary display (the one holding workspace 1 in Monique). Run by `workspace-watch` on every workspace or display change. |
| `workspace-watch` | started by sway: on every workspace or display change it names secondary-display workspaces after their display (no number) and hides waybar while a `max-` workspace is shown on the primary display. |
| `move-display` | moves the focused window to the other screen / monitor (main ↔ secondary), whatever its position. `$mod+Shift+m`. |
| `set-wallpaper` | matuwall hook: regenerates colors (matugen) and the copies for gtklock and wlogout. |
| `cliphist` (sway) | clipboard history (text and images). `$mod+p` opens it in fuzzel; Enter copies the chosen entry again. |
| `toggle-kitty` | focuses an existing kitty instance (via socket `unix:/tmp/kitty-socket`) or launches a new one when none is listening. Meant to be bound to a global window manager hotkey (that part does not live in this repo). |
