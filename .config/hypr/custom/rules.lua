hl.window_rule({
  name = "blurForKitty",
  match = { class = "kitty" },
  opacity = "0.80",
  no_blur = false
})

hl.window_rule({
  name = "blurForDiscordVesktop",
  match = { class = "vesktop" },
  opacity = "0.90 override 0.90 override",
  no_blur = false
})
