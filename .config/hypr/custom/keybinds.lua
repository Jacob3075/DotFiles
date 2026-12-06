hl.bind("CTRL+SUPER+ALT+Slash", hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.lua"),
  { description = "Edit user keybinds" })

--# Unbind default keybinds
-- (loaded after hyprland/keybinds.lua, so these remove the defaults)
hl.unbind("SUPER + Tab")                 -- Workspace overview
hl.unbind("SUPER + ALT + A")             -- Left sidebar (detached)
hl.unbind("SUPER + O")                   -- Left sidebar (duplicate of SUPER+A)
hl.unbind("SHIFT + SUPER + ALT + Slash") -- Welcome screen
hl.unbind("CTRL + SUPER + SHIFT + D")    -- Toggle light/dark mode
hl.unbind("CTRL + SUPER + P")            -- Cycle panel family
hl.unbind("CTRL + SUPER + ALT + Left")   -- Focus busy workspace left
hl.unbind("CTRL + SUPER + ALT + Right")  -- Focus busy workspace right
hl.unbind("SUPER + SHIFT + Page_Up")     -- Send window to workspace left
hl.unbind("SUPER + SHIFT + Page_Down")   -- Send window to workspace right
hl.unbind("SUPER + SHIFT + mouse_up")    -- Send window left/right via scroll
hl.unbind("SUPER + SHIFT + mouse_down")
hl.unbind("SUPER + ALT + mouse_up")
hl.unbind("SUPER + ALT + mouse_down")
hl.unbind("SUPER + S")                     -- Toggle scratchpad (CTRL+SUPER+S kept)
hl.unbind("CTRL + SUPER + BracketLeft")    -- Focus workspace -1
hl.unbind("CTRL + SUPER + BracketRight")   -- Focus workspace +1
hl.unbind("CTRL + SUPER + Up")             -- Focus workspace r-5
hl.unbind("CTRL + SUPER + Down")           -- Focus workspace r+5
hl.unbind("SUPER + SHIFT + L")             -- Sleep
hl.unbind("CTRL + SHIFT + SUPER + Delete") -- Power off
hl.unbind("SUPER + T")                     -- Terminal (SUPER+Return kept)
hl.unbind("CTRL + ALT + T")                -- Terminal
-- hl.unbind("SUPER + ALT + F1")               -- Virtual machine submap (submap bind, may not take)
hl.unbind("SUPER + P")                     -- Pin (now SUPER+Grave)
hl.unbind("SUPER + BracketLeft")           -- Focus window left (now SUPER+H)
hl.unbind("SUPER + BracketRight")          -- Focus window right (now SUPER+L)
hl.unbind("SUPER + Page_Up")               -- Focus workspace left (now SUPER+Left)
hl.unbind("SUPER + Page_Down")             -- Focus workspace right (now SUPER+Right)
hl.unbind("CTRL + Page_Up")                -- Focus workspace left (now SUPER+Left)
hl.unbind("CTRL + Page_Down")              -- Focus workspace right (now SUPER+Right)
hl.unbind("CTRL + SUPER + Left")           -- Focus workspace left (now SUPER+Left)
hl.unbind("CTRL + SUPER + Right")          -- Focus workspace right (now SUPER+Right)
hl.unbind("SUPER + J")                     -- Toggle bar (now focus window down)
hl.unbind("SUPER + K")                     -- On-screen keyboard (now focus window up)
hl.unbind("SUPER + L")                     -- Lock session (now focus window right)
hl.unbind("SUPER + SHIFT + Left")          -- Move window left (now send to workspace)
hl.unbind("SUPER + SHIFT + Right")         -- Move window right (now send to workspace)
for i = 1, 10 do
  hl.unbind("SUPER + ALT + " .. (i % 10))  -- Send to workspace (now SUPER+SHIFT+1..0)
end

--# Rebinds
-- Focus prev/next workspace with SUPER+Left/Right
hl.bind("SUPER + Left", hl.dsp.focus({ workspace = "r-1" }), { description = "Workspace: Focus left" })
hl.bind("SUPER + Right", hl.dsp.focus({ workspace = "r+1" }), { description = "Workspace: Focus right" })

-- Send active window to prev/next workspace with SUPER+SHIFT+Left/Right
hl.bind("SUPER + SHIFT + Left", hl.dsp.window.move({ workspace = "r-1", follow = false }),
  { description = "Window: Send to workspace left" })
hl.bind("SUPER + SHIFT + Right", hl.dsp.window.move({ workspace = "r+1", follow = false }),
  { description = "Window: Send to workspace right" })

-- Vim-style window focus (H/J/K/L)
hl.bind("SUPER + H", hl.dsp.focus({ direction = "l" }), { description = "Window: Focus left" })
hl.bind("SUPER + J", hl.dsp.focus({ direction = "d" }), { description = "Window: Focus down" })
hl.bind("SUPER + K", hl.dsp.focus({ direction = "u" }), { description = "Window: Focus up" })
hl.bind("SUPER + L", hl.dsp.focus({ direction = "r" }), { description = "Window: Focus right" })

-- Old SUPER+J/K actions moved here (displaced by vim-style focus)
hl.bind("SUPER + SHIFT + J", hl.dsp.global("quickshell:barToggle"), { description = "Shell: Toggle bar" })
hl.bind("SUPER + SHIFT + K", hl.dsp.global("quickshell:oskToggle"), { description = "Shell: Toggle on-screen keyboard" })

-- Pin moved from SUPER+P
hl.bind("SUPER + Grave", hl.dsp.window.pin(), { description = "Window: Pin" })

-- Send window to workspace (1, 2, 3,...) with SUPER+SHIFT+1..0
for i = 1, 10 do
  hl.bind("SUPER + SHIFT + " .. (i % 10), function()
    hl.dispatch(hl.dsp.window.move({ workspace = workspace_in_group(i), follow = false }))
  end, { description = "Window: Send to workspace " .. i })
end

-- Keep SUPER_R from opening the search overlay (previously commented out in
-- hyprland/keybinds.lua). Unbind both main-config binds, then re-add only the
-- fuzzel fallback.
hl.unbind("SUPER + SUPER_R")
hl.bind("SUPER + SUPER_R", hl.dsp.exec_cmd("qs -c $qsConfig ipc call TEST_ALIVE || pkill fuzzel || fuzzel"))
