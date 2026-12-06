# DotFiles

My Linux configs (CachyOS, Hyprland). This is a **bare git repo** with `$HOME` as the work tree: files stay in place, no symlinks, no extra tools.

The old 2021–2024 setup (i3, awesome, qtile, polybar, rofi, …) is in the history before the *Remove old configs* commit, and on branch `archive-2024`.

## Using it

```fish
# defined in ~/.config/fish/conf.d/zz-personal.fish
alias dot 'git --git-dir=$HOME/.dotfiles --work-tree=$HOME'

dot status                  # only shows tracked files
dot add ~/.config/foo/bar   # start tracking a file
dot commit -m "…" && dot push
```

Untracked files are hidden (`status.showUntrackedFiles no`), so nothing in `$HOME` is added unless named explicitly.

## Setting up a new machine

```bash
git clone --bare https://github.com/Jacob3075/DotFiles ~/.dotfiles
alias dot='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'
dot config status.showUntrackedFiles no
dot checkout   # fails if files already exist: move them away and retry
```

Then, in order:

1. Install [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) (see below), then run `dot checkout -- .` to put my overrides back on top of what its installer wrote.
2. Clone the shell: `git clone https://github.com/pctrade/end4-pC ~/.config/quickshell/end4-pC`.
3. Restore `/etc` configs: `etc-snapshot restore`.
4. Recreate the secrets listed below.
5. Open `nvim` once to let lazy.nvim install plugins from `lazy-lock.json`.

## What's tracked

| Path | What |
|---|---|
| `.config/hypr/custom/` | My Hyprland overrides on top of dots-hyprland (kept by its installer) |
| `.config/hypr/monitors.lua`, `hypridle.conf`, `hyprlock.conf` | Machine-specific Hyprland bits |
| `.config/hypr/hyprland/shellOverrides/main.lua` | Shell settings (installer blanks this file) |
| `.config/kitty/kitty.conf` | Installer overwrites this; my changes: `window_margin_width 8`, ctrl+f search maps commented out |
| `.config/fish/conf.d/` | Personal fish config (aliases, PATH, zoxide). `config.fish` itself is left as upstream |
| `.config/nvim/` | Neovim config (lazy.nvim) |
| `.config/herdr/config.toml` | herdr keys and UI |
| `.claude/settings.json`, `.claude/statusline.sh` | Claude Code settings and status line |
| `.config/opencode/` | opencode config (`opencode.jsonc`, `cli.json`, `tui.jsonc`) |
| `.local/bin/etc-snapshot` | Tracks configs that live in `/etc` (see below) |
| `.local/share/etc-snapshot/` | The `/etc` snapshots (CoolerControl fan curves etc.) |

## Hyprland / quickshell (upstream projects)

Not tracked here; installed from upstream and customised through the files above.

| Project | Location | Last known version |
|---|---|---|
| [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) | `~/.cache/dots-hyprland` | `cb1c428b` (2026-11-08) |
| [pctrade/end4-pC](https://github.com/pctrade/end4-pC) (quickshell, `qsConfig = end4-pC`) | `~/.config/quickshell/end4-pC` | `8135351` (2026-11-07) |

**Updating dots-hyprland:** its `./setup install` overwrites most of `~/.config`, and deletes `~/.config/quickshell/end4-pC` unless run with `--skip-quickshell`. After updating:

```fish
dot status                         # tracked files the installer changed
dot diff                           # see what changed
dot checkout -- <file>             # take mine back (or keep theirs and re-apply)
```

Fuller notes are in `.config/hypr/custom/UPDATE.md`.

## /etc configs

`/etc` is outside `$HOME`, so `etc-snapshot` copies an allowlist of files (`~/.config/etc-snapshot/files`) into `~/.local/share/etc-snapshot/`, where they are tracked.

```fish
etc-snapshot           # refresh the snapshot after changing something
etc-snapshot diff      # /etc vs snapshot
etc-snapshot restore   # copy back into /etc (sudo, asks first)
```

Only list files without secrets. CoolerControl's `.passwd`, `.tokens`, `.session_key`, TLS key and `sessions/` are deliberately left out.

## Not tracked (recreate by hand)

| Path | What |
|---|---|
| `~/.claude/secrets/` | Trek MCP machine credentials (`trek-machine-id`, `trek-machine-secret`) and `trek-headers.sh` |
| `~/.config/opencode/.secrets/` | Trek OAuth client for opencode (`trek-client-id`, `trek-client-secret`) |
| `~/.config/opencode/certs/gateway-root.crt` | Home-server gateway CA; referenced by `NODE_EXTRA_CA_CERTS` in fish and Claude settings |
| `~/.config/opencode/service.json` | Contains a password |
| `~/.claude.json`, `~/.claude/.credentials.json` | Claude Code account state and login |
| herdr integration files | `~/.claude/hooks/herdr-agent-state.sh`, `~/.config/opencode/herdr-*`, `plugins/herdr-agent-state.js`: reinstalled by herdr |
| Wallpaper-generated colours | `hypr/hyprland/colors.lua`, `hyprlock/colors.conf`, `fuzzel_theme.ini` (matugen) |
