local bin = require("util.bin")
local eyetemp = require("util.eyetemp")
local submap = require("util.submap")
local zen = require("util.zen")
local zoom = require("util.zoom")
local record = require("util.record")
local mouse = require("util.mouse")
local process = require("util.process")
local notif = require("util.notify")
local bind = require("util.bind")

-- Reload config
bind("SUPER + R", function()
  -- catch type errs(not runtime), unused var etc.
  if process.run_ok("lua-language-server --check $DOTFILES/configs/hypr --checklevel=Hint", 5) then
    hl.dispatch(hl.dsp.reload_config())
  else
    notif.send("Config Reload Failed", nil, {
      timeout = 1500,
      app_name = "Hyprland",
      icon = "dialog-error",
      transient = true,
    })
  end
end)

-- Power menu
bind({
  "XF86PowerOff",
  "SUPER + BACKSPACE",
}, hl.dsp.exec_cmd(bin.script.powermenu))

-- Media keys
bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(bin.script.mediactl .. " volume-up"), { repeating = true })
bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(bin.script.mediactl .. " volume-down"), { repeating = true })
bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(bin.script.mediactl .. " brightness-up"), { repeating = true })
bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(bin.script.mediactl .. " brightness-down"), { repeating = true })
bind("XF86AudioMute", hl.dsp.exec_cmd(bin.script.mediactl .. " mute"))
bind("XF86AudioMicMute", hl.dsp.exec_cmd(bin.script.mediactl .. " mic-mute"))

bind("XF86AudioStop", hl.dsp.exec_cmd("playerctl stop"))
bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"))
bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))

-- Toggle zen mode
bind("SUPER + SHIFT + Z", function()
  zen.toggle()
end)

-- Zoom in and out
bind({
  "SUPER + SHIFT + mouse_up",
  "SUPER + EQUAL",
}, function()
  zoom.up()
end)

bind({
  "SUPER + SHIFT + mouse_down",
  "SUPER + MINUS",
}, function()
  zoom.down()
end)

bind({
  "SUPER + SHIFT + mouse:272",
  "SUPER + BACKSPACE",
}, function()
  zoom.reset()
end)

bind("SUPER + U", function()
  submap.enter("Util")
end)

hl.define_submap("Util", function()
  bind("SHIFT + S", submap.exec_once(hl.dsp.exec_cmd(bin.script.screenshot .. " --full")))
  bind("S", submap.exec_once(hl.dsp.exec_cmd(bin.script.screenshot .. " --region --copy")))
  bind("T", submap.exec_once(hl.dsp.exec_cmd(bin.script.screenshot .. " --region --tmp --copy")))
  bind("O", submap.exec_once(hl.dsp.exec_cmd(bin.script.ocr)))
  bind("C", submap.exec_once(hl.dsp.exec_cmd(bin.app.colorpicker)))
  bind("R", submap.exec_once(record.toggle))
  bind("L", hl.dsp.exec_cmd(bin.app.lockscreen))

  bind("E", eyetemp.toggle)
  bind("1", hl.dsp.exec_cmd(bin.script.mediactl .. " mute"))
  bind("2", hl.dsp.exec_cmd(bin.script.mediactl .. " mic-mute"))
  bind("3", hl.dsp.exec_cmd(bin.script.mediactl .. " volume-down"), { repeating = true })
  bind("4", hl.dsp.exec_cmd(bin.script.mediactl .. " volume-up"), { repeating = true })
  bind("5", hl.dsp.exec_cmd(bin.script.mediactl .. " brightness-down"), { repeating = true })
  bind("6", hl.dsp.exec_cmd(bin.script.mediactl .. " brightness-up"), { repeating = true })
  bind("7", hl.dsp.exec_cmd("playerctl previous"))
  bind("8", hl.dsp.exec_cmd("playerctl next"))
  bind("9", hl.dsp.exec_cmd("playerctl play-pause"))

  bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))
end)

bind("SUPER  + Q", function()
  submap.enter("Mouse Mode")
end)

hl.define_submap("Mouse Mode", function()
  -- Normal speed
  bind({ "left", "h" }, function()
    mouse.move("left")
  end, { repeating = true })

  bind({ "down", "j" }, function()
    mouse.move("down")
  end, { repeating = true })

  bind({ "right", "l" }, function()
    mouse.move("right")
  end, { repeating = true })

  bind({ "up", "k" }, function()
    mouse.move("up")
  end, { repeating = true })

  -- Slow speed
  bind({ "SHIFT + left", "SHIFT + h" }, function()
    mouse.move("left", "slow")
  end, { repeating = true })

  bind({ "SHIFT + down", "SHIFT + j" }, function()
    mouse.move("down", "slow")
  end, { repeating = true })

  bind({ "SHIFT + right", "SHIFT + l" }, function()
    mouse.move("right", "slow")
  end, { repeating = true })

  bind({ "SHIFT + up", "SHIFT + k" }, function()
    mouse.move("up", "slow")
  end, { repeating = true })

  bind("KP_Insert", function()
    mouse.click("left")
  end)
  bind("KP_Enter", function()
    mouse.click("right")
  end)
  bind("KP_Delete", function()
    mouse.click("middle")
  end)
  bind("KP_End", mouse.toggle)

  bind("Q", function()
    mouse.click("left")
  end)
  bind("W", function()
    mouse.click("right")
  end)
  bind("E", function()
    mouse.click("middle")
  end)
  bind("R", mouse.toggle)

  bind("D", submap.exec_once(mouse.hide))
  bind("C", submap.exec_once(mouse.center))

  -- I dont have an arrowkeys :(
  bind("Alt_R", hl.dsp.send_shortcut({ mods = "", key = "Left" }))
  bind("slash", hl.dsp.send_shortcut({ mods = "", key = "Up" }))
  bind("Menu", hl.dsp.send_shortcut({ mods = "", key = "Down" }))
  bind("Control_L", hl.dsp.send_shortcut({ mods = "", key = "Right" }))

  bind("escape", mouse.reset)
end)
