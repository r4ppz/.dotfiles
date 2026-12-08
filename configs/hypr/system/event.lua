local monitor = require("system.monitor")
local notif = require("util.notify")

hl.on("hyprland.start", function()
  monitor.apply_config()

  hl.exec_cmd("warp-cli connect")
  hl.exec_cmd("warp-taskbar")
end)

hl.on("hyprland.shutdown", function()
  -- absolutely nothing
end)

hl.on("monitor.added", function(m)
  if m.name == monitor.external then
    monitor.apply_config()
  end
end)

hl.on("monitor.removed", function(m)
  if m.name == monitor.external then
    monitor.apply_config()
  end
end)

hl.on("config.reloaded", function()
  notif.send("Config Reloaded", nil, {
    timeout = 1500,
    app_name = "Hyprland",
    icon = "dialog-information",
    transient = true,
  })
end)
