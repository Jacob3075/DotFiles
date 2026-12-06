# Personal update notes — dots-hyprland + end4-pC

Last updated: 2026-11-10
Kept in `~/.config/hypr/custom/` so dots-hyprland updates cannot delete it.

> Next time, ask the agent:
> **"Read ~/.config/hypr/custom/UPDATE.md and update dots-hyprland and end4-pC following it."**

---

## TL;DR — update checklist

```bash
# 1. Snapshot personal stuff that the installer deletes/overwrites
~/.config/hypr/custom/scripts/ii-update-protect.sh save

# 2. Update the dots-hyprland clone
cd ~/.cache/dots-hyprland
git pull

# 3. Reinstall/update configs
./setup install
#    Optional: --skip-quickshell to leave ~/.config/quickshell/end4-pC alone

# 4. Restore what the installer clobbered
~/.config/hypr/custom/scripts/ii-update-protect.sh restore

# 5. Update the shell fork itself
cd ~/.config/quickshell/end4-pC
git pull --ff-only
killall ydotool qs quickshell 2>/dev/null; sleep 1
qs -c end4-pC > /tmp/qs-end4-pC.log 2>&1 &

# 6. Refresh the snapshot for next time
~/.config/hypr/custom/scripts/ii-update-protect.sh save

# 7. Verify (see "Verification" below)
```

---

## Environment

| Thing | Path / value |
|---|---|
| dots-hyprland clone | `/home/jacob/.cache/dots-hyprland` (origin: `end-4/dots-hyprland`) |
| Active shell config | `~/.config/quickshell/end4-pC` (fork: `pctrade/end4-pC`) |
| Shell settings | `~/.config/illogical-impulse/config.json` (not managed by installer) |
| Personal Hyprland overlay | `~/.config/hypr/custom/` |
| Protect script | `~/.config/hypr/custom/scripts/ii-update-protect.sh` |
| Protect backup | `~/.local/share/ii-update-protect/` |
| `qsConfig` | `end4-pC` |

---

## What `./setup install` does to `~/.config`

Source: `sdata/subcmd-install/3.files-legacy.sh`

| Target | Method | Result |
|---|---|---|
| Most of `dots/.config/*` | `rsync -a --delete` | overwrites + deletes extra files |
| `~/.config/quickshell` | `rsync -a --delete` (whole dir) | **deletes `end4-pC`** (repo only has `ii`) |
| `~/.config/hypr/hyprland` | `rsync -a --delete` | overwrites + deletes extra files |
| `~/.config/fish` | sync, excludes `conf.d` | `conf.d/` is safe |
| `hypridle.conf`, `hyprlock.conf` | auto-backup | local kept, repo version saved as `.new` |
| `hypr/custom` | `--ignore-existing` | **preserved** |

The installer may also offer to back up clashing top-level dirs to
`~/ii-original-dots-backup` (separate safety net, not required).

`./setup exp-update` does **not** use `--delete` (so `end4-pC` survives) and supports
`~/.config/illogical-impulse/updateignore`, but it is labeled experimental.

---

## Personal config that is now protected

### In `~/.config/hypr/custom/` (preserved by the installer)

- **`variables.lua`**
  - `hl.env("qsConfig", "end4-pC")`
  - `browser` order: firefox first
  - `codeEditor` order: nvim first
- **`general.lua`**
  - `decoration.shadow.render_power = 4` (default 10)
- **`keybinds.lua`**
  - `hl.unbind("SUPER + SUPER_R")` then re-binds only the fuzzel fallback
    (the search-overlay bind on `SUPER + SUPER_R` must stay disabled)
  - plus the pre-existing unbind/rebind block and vim-style focus
- **`rules.lua`**, **`env.lua`**, **`scripts/`** — pre-existing personal stuff

### Via `ii-update-protect.sh` (deleted/overwritten by installer)

- `~/.config/quickshell/end4-pC` — whole directory (53 MB originally, 86 MB after 2026-11-10 update)
- `~/.config/hypr/hyprland/shellOverrides/main.lua` — settings from the shell's Settings app
  (rounding 22, gaps 2/5, blur, opacity, input, numlock, …)
- kitty `window_margin_width` value (currently **8**, default 21.75)

### Safe by installer design

- `~/.config/hypr/hypridle.conf` — your 15/30 min timeouts, no lock listener
- `~/.config/hypr/hyprlock.conf` — `$TIME12`
- `~/.config/fish/conf.d/` — incl. `zz-user-restore.fish`
- `~/.config/illogical-impulse/config.json`
- `~/.config/hypr/monitors.lua`

### Not protected (minor, regenerates)

- `~/.config/fish/fish_variables` — pure-prompt/fisher universal vars
- matugen-generated files: `hyprland/colors.lua`, `hyprlock/colors.conf`,
  `fuzzel/fuzzel_theme.ini`, `kdeglobals`, `dolphinrc`

---

## Verification

```bash
# Hyprland config loaded without errors
hyprctl configerrors

# Personal Hyprland overrides applied
hyprctl getoption decoration:shadow:render_power   # -> int: 4
hyprctl getoption decoration:rounding              # -> int: 22 (shell setting)

# Shell is the fork, and IPC is alive
pgrep -a qs                    # -> qs -c end4-pC
qs -c end4-pC ipc show

# end4-pC present after an install
test -d ~/.config/quickshell/end4-pC && echo ok

# kitty padding restored
grep '^window_margin_width' ~/.config/kitty/kitty.conf   # -> 8

# qsConfig seen by Hyprland
hyprctl dispatch 'hl.dsp.exec_cmd("sh -c \"echo $qsConfig > /tmp/qsconfig.txt\"")'
cat /tmp/qsconfig.txt          # -> end4-pC
```

---

## How to detect what an update would clobber (agent reference)

```bash
cd /home/jacob/.cache/dots-hyprland

# Files the user changed inside repo-managed dirs (would be overwritten)
for d in $(ls -A dots/.config); do
  if [ -d "dots/.config/$d" ] && [ -d "$HOME/.config/$d" ]; then
    diff -rq "dots/.config/$d" "$HOME/.config/$d" 2>/dev/null | grep '^Files '
  elif [ -f "dots/.config/$d" ] && [ -f "$HOME/.config/$d" ]; then
    cmp -s "dots/.config/$d" "$HOME/.config/$d" || echo "Files dots/.config/$d and $HOME/.config/$d differ"
  fi
done

# User-only files inside synced dirs (would be DELETED by rsync --delete)
for d in $(ls -A dots/.config); do
  if [ -d "dots/.config/$d" ] && [ -d "$HOME/.config/$d" ]; then
    diff -rq "dots/.config/$d" "$HOME/.config/$d" 2>/dev/null | grep "^Only in $HOME/.config/$d"
  fi
done

# Ignore whitespace when the only change might be reformatting
diff -uw dots/.config/hypr/hyprland/general.lua ~/.config/hypr/hyprland/general.lua
```

---

## Snapshot (2026-11-10)

- dots-hyprland: `cb1c428b` — *readme: fix star graph*, 2026-11-08
  (includes `457ef25` *fix(hypr): prevent Super shortcuts from opening search*)
- end4-pC: `8135351` — *Merge PR #255 (sidebar media controls)*, 2026-11-07
- Protect backup: `~/.local/share/ii-update-protect/` (end4-pC 86 MB + shellOverrides + kitty margin 8)

## Known startup warnings (benign / upstream)

- `~/.face` missing (UserAvatar)
- some missing icons / `wallpaper/category.txt`
- `BarContent.qml: Cannot assign to read-only property "mirrored"`
  — bug in the fork's latest code, not caused by this setup
