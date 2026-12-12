local notif = require("util.notify")
local zen = require("util.zen")
local bind = require("util.bind")

M = {}

local MAX_TIMEOUT = 60 * 1000

--- Starts or restarts inactivity timer.
local stimer = nil
local function start_timer(timeout)
  if stimer then
    stimer:set_enabled(false)
  end
  stimer = hl.timer(function()
    hl.dispatch(hl.dsp.submap("reset"))
  end, { timeout = timeout, type = "oneshot" })
end

--- Enters a submap +  timer + notif
function M.enter(display_name, timeout)
  hl.dispatch(hl.dsp.submap(display_name))
  if timeout ~= false then
    start_timer(timeout or MAX_TIMEOUT)
  end

  -- keybinds.submap event maybe?
  if zen.is_zen() then
    notif.send("Submap", display_name, {
      timeout = 1000,
      app_name = "Hyprland Submap",
      icon = "dialog-information",
      transient = true,
    })
  end
end

--- Binds a key to open a URL in a browser
function M.bind_site(browser, key, site_url)
  bind(key, hl.dsp.exec_cmd(browser .. " --new-tab " .. site_url))
  bind("SUPER" .. " + " .. key, hl.dsp.exec_cmd(browser .. " --app=" .. site_url))
end

--- Runs an action, then leaves the current submap.
function M.exec_once(action)
  return function()
    if type(action) == "function" then
      action()
    else
      hl.dispatch(action)
    end
    hl.dispatch(hl.dsp.submap("reset"))
  end
end

return M
