-- Personal overrides. Kept in custom/ so dots-hyprland updates don't overwrite them.
-- Loaded by hyprland/keybinds.lua after hyprland/variables.lua.

-- Shell config folder under ~/.config/quickshell
hl.env("qsConfig", "end4-pC")

-- App launch priority
browser = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'firefox' 'google-chrome-stable' 'zen-browser' 'brave' 'chromium' 'microsoft-edge-stable' 'opera' 'librewolf'"
codeEditor = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'command -v nvim && kitty -1 nvim' 'windsurf' 'antigravity' 'code' 'codium' 'cursor' 'zed' 'zedit' 'zeditor' 'kate' 'gnome-text-editor' 'emacs' 'command -v micro && kitty -1 micro'"
