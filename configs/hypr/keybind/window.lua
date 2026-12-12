local submap = require("util.submap")
local ws = require("util.workspace")
local bind = require("util.bind")

-- Sway inspired
bind("SUPER + SHIFT + Q", hl.dsp.window.close())
bind("SUPER + SHIFT + SPACE", hl.dsp.window.float({ action = "toggle" }))

-- Focus/cycle window
bind("ALT + TAB", function()
  if ws.has_floating_windows() then
    hl.dispatch(hl.dsp.window.cycle_next({
      next = true,
    }))
    hl.dispatch(hl.dsp.window.bring_to_top())
  elseif ws.get_layout() == "master" then
    hl.dispatch(hl.dsp.layout("rollnext"))
  elseif ws.get_layout() == "scrolling" then
    hl.dispatch(hl.dsp.layout("focus r"))
  end
end)

bind("ALT + SHIFT + TAB", function()
  if ws.has_floating_windows() then
    hl.dispatch(hl.dsp.window.cycle_next({
      next = false,
    }))
    hl.dispatch(hl.dsp.window.bring_to_top())
  elseif ws.get_layout() == "master" then
    hl.dispatch(hl.dsp.layout("rollprev"))
  elseif ws.get_layout() == "scrolling" then
    hl.dispatch(hl.dsp.layout("focus l"))
  end
end)

bind("SUPER + J", function()
  if ws.get_layout() == "scrolling" then
    hl.dispatch(hl.dsp.layout("focus l"))
  end
end)

bind("SUPER + K", function()
  if ws.get_layout() == "scrolling" then
    hl.dispatch(hl.dsp.layout("focus r"))
  end
end)

-- Fullscreen
bind("SUPER + F", hl.dsp.window.fullscreen({ action = "toggle" }))
bind(
  "SUPER + SHIFT + F",
  hl.dsp.window.fullscreen_state({
    internal = 0,
    client = 2,
    action = "toggle",
  })
)

-- Mouse window movement and resizing
bind("SUPER + mouse:272", hl.dsp.window.drag())
bind("SUPER + mouse:273", hl.dsp.window.resize())

-- Window actions submap
bind("SUPER + W", function()
  submap.enter("Window")
end)

hl.define_submap("Window", function()
  -- Nvim inspired?
  bind("Q", submap.exec_once(hl.dsp.window.close()))
  bind({ "LEFT", "H" }, submap.exec_once(hl.dsp.focus({ direction = "l" })))
  bind({ "RIGHT", "L" }, submap.exec_once(hl.dsp.focus({ direction = "r" })))
  bind({ "UP", "K" }, submap.exec_once(hl.dsp.focus({ direction = "u" })))
  bind({ "DOWN", "J" }, submap.exec_once(hl.dsp.focus({ direction = "d" })))

  bind({ "SUPER + LEFT", "SUPER + H" }, hl.dsp.focus({ direction = "l" }))
  bind({ "SUPER + RIGHT", "SUPER + L" }, hl.dsp.focus({ direction = "r" }))
  bind({ "SUPER + UP", "SUPER + K" }, hl.dsp.focus({ direction = "u" }))
  bind({ "SUPER + DOWN", "SUPER + J" }, hl.dsp.focus({ direction = "d" }))

  bind("SHIFT + Q", submap.exec_once(hl.dsp.window.kill()))
  bind("C", submap.exec_once(hl.dsp.window.center()))

  bind("F", hl.dsp.window.fullscreen({ action = "toggle" }))
  bind(
    "SHIFT + F",
    hl.dsp.window.fullscreen_state({
      internal = 0,
      client = 2,
      action = "toggle",
    })
  )

  bind("T", hl.dsp.window.float({ action = "toggle" }))
  bind("P", function()
    hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
    hl.dispatch(hl.dsp.window.pin())
  end)

  bind({
    "SUPER + SHIFT + LEFT",
    "SUPER + SHIFT + H",
  }, hl.dsp.window.move({ direction = "l" }), { repeating = true })
  bind({
    "SUPER + SHIFT + RIGHT",
    "SUPER + SHIFT + L",
  }, hl.dsp.window.move({ direction = "r" }), { repeating = true })
  bind({
    "SUPER + SHIFT + UP",
    "SUPER + SHIFT + K",
  }, hl.dsp.window.move({ direction = "u" }), { repeating = true })
  bind({
    "SUPER + SHIFT + DOWN",
    "SUPER + SHIFT + J",
  }, hl.dsp.window.move({ direction = "d" }), { repeating = true })

  bind({
    "SHIFT + LEFT",
    "SHIFT + H",
  }, submap.exec_once(hl.dsp.window.move({ direction = "l" })), { repeating = true })
  bind({
    "SHIFT + RIGHT",
    "SHIFT + L",
  }, submap.exec_once(hl.dsp.window.move({ direction = "r" })), { repeating = true })
  bind({
    "SHIFT + UP",
    "SHIFT + K",
  }, submap.exec_once(hl.dsp.window.move({ direction = "u" })), { repeating = true })
  bind({
    "SHIFT + DOWN",
    "SHIFT + J",
  }, submap.exec_once(hl.dsp.window.move({ direction = "d" })), { repeating = true })

  bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))

  -- Nested submap

  bind({ "SUPER + R", "R" }, function()
    submap.enter("Resize")
  end)

  hl.define_submap("Resize", function()
    local step = 20

    bind({
      "RIGHT",
      "l",
    }, hl.dsp.window.resize({ x = step, y = 0, relative = true }), { repeating = true })

    bind({
      "left",
      "H",
    }, hl.dsp.window.resize({ x = -step, y = 0, relative = true }), { repeating = true })

    bind({
      "UP",
      "K",
    }, hl.dsp.window.resize({ x = 0, y = -step, relative = true }), { repeating = true })

    bind({
      "DOWN",
      "J",
    }, hl.dsp.window.resize({ x = 0, y = step, relative = true }), { repeating = true })

    bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))
  end)
end)
