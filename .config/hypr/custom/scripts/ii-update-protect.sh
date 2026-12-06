#!/usr/bin/env bash
# Protect the personal bits that dots-hyprland's "./setup install" deletes or overwrites.
#
# Usage:
#   ii-update-protect.sh save      # run BEFORE updating
#   ii-update-protect.sh restore   # run AFTER updating
#   ii-update-protect.sh status    # show what is currently backed up
#
# What it protects:
#   - ~/.config/quickshell/end4-pC   (deleted by rsync --delete on ~/.config/quickshell)
#   - ~/.config/hypr/hyprland/shellOverrides/main.lua (overwritten with an empty file)
#   - the kitty window_margin_width value (kitty.conf is overwritten)
#
# Your Hyprland overrides live in ~/.config/hypr/custom/ and are preserved by the
# installer itself, so they are not backed up here.

set -euo pipefail

BACKUP_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/ii-update-protect"
QUICKSHELL_DIR="$HOME/.config/quickshell"
CUSTOM_SHELL="$QUICKSHELL_DIR/end4-pC"
SHELL_OVERRIDES="$HOME/.config/hypr/hyprland/shellOverrides/main.lua"
KITTY_CONF="$HOME/.config/kitty/kitty.conf"

save() {
  mkdir -p "$BACKUP_DIR"

  if [[ -d "$CUSTOM_SHELL" ]]; then
    echo "Saving $CUSTOM_SHELL ..."
    rsync -a --delete "$CUSTOM_SHELL"/ "$BACKUP_DIR/end4-pC"/
  else
    echo "WARN: $CUSTOM_SHELL not found, skipping"
  fi

  if [[ -f "$SHELL_OVERRIDES" ]]; then
    echo "Saving shellOverrides/main.lua ..."
    cp -f "$SHELL_OVERRIDES" "$BACKUP_DIR/shellOverrides-main.lua"
  else
    echo "WARN: $SHELL_OVERRIDES not found, skipping"
  fi

  if [[ -f "$KITTY_CONF" ]]; then
    echo "Saving kitty window_margin_width ..."
    awk '/^window_margin_width/ {print $2; found=1} END {if (!found) print ""}' \
      "$KITTY_CONF" > "$BACKUP_DIR/kitty-margin"
  fi

  echo "Saved to $BACKUP_DIR"
}

restore() {
  if [[ -d "$BACKUP_DIR/end4-pC" ]]; then
    echo "Restoring $CUSTOM_SHELL ..."
    mkdir -p "$QUICKSHELL_DIR"
    rsync -a --delete "$BACKUP_DIR/end4-pC"/ "$CUSTOM_SHELL"/
  else
    echo "WARN: no end4-pC backup found in $BACKUP_DIR"
  fi

  if [[ -f "$BACKUP_DIR/shellOverrides-main.lua" ]]; then
    echo "Restoring shellOverrides/main.lua ..."
    mkdir -p "$(dirname "$SHELL_OVERRIDES")"
    cp -f "$BACKUP_DIR/shellOverrides-main.lua" "$SHELL_OVERRIDES"
  else
    echo "WARN: no shellOverrides backup found in $BACKUP_DIR"
  fi

  if [[ -f "$BACKUP_DIR/kitty-margin" ]]; then
    local margin
    margin="$(cat "$BACKUP_DIR/kitty-margin")"
    if [[ -n "$margin" && -f "$KITTY_CONF" ]]; then
      echo "Restoring kitty window_margin_width $margin ..."
      if grep -q '^window_margin_width' "$KITTY_CONF"; then
        sed -i "s/^window_margin_width .*/window_margin_width $margin/" "$KITTY_CONF"
      else
        printf '\nwindow_margin_width %s\n' "$margin" >> "$KITTY_CONF"
      fi
    fi
  fi

  if command -v hyprctl >/dev/null 2>&1; then
    hyprctl reload >/dev/null 2>&1 || true
  fi

  echo "Restore done."
}

status() {
  if [[ ! -d "$BACKUP_DIR" ]]; then
    echo "No backup yet ($BACKUP_DIR does not exist)."
    return
  fi
  echo "Backup dir: $BACKUP_DIR"
  if [[ -d "$BACKUP_DIR/end4-pC" ]]; then
    echo "  end4-pC:            $(du -sh "$BACKUP_DIR/end4-pC" | cut -f1)"
  else
    echo "  end4-pC:            MISSING"
  fi
  if [[ -f "$BACKUP_DIR/shellOverrides-main.lua" ]]; then
    echo "  shellOverrides:     saved"
  else
    echo "  shellOverrides:     MISSING"
  fi
  if [[ -f "$BACKUP_DIR/kitty-margin" ]]; then
    echo "  kitty margin:       $(cat "$BACKUP_DIR/kitty-margin")"
  else
    echo "  kitty margin:       MISSING"
  fi
}

case "${1:-}" in
  save) save ;;
  restore) restore ;;
  status) status ;;
  *)
    echo "Usage: $0 {save|restore|status}"
    exit 1
    ;;
esac
