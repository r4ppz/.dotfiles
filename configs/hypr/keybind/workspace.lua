local const = require("util.constant")
local monitor = require("system.monitor")
local ws = require("util.workspace")
local wsrule = require("appearance.workspacerule")
local bind = require("util.bind")

-- Switch focus between monitors
bind(const.mod .. " + BRACKETLEFT", hl.dsp.focus({ monitor = monitor.external }))
bind(const.mod .. " + BRACKETRIGHT", hl.dsp.focus({ monitor = monitor.internal }))

-- Go to previous workspace
bind(const.mod .. " + TAB", hl.dsp.focus({ workspace = "previous" }))

-- Workspace navigation
bind({
  "Page_Up",
  const.mod .. " + mouse_up",
  const.mod .. " + COMMA",
  const.mod .. " + I",
}, hl.dsp.focus({ workspace = "e-1" }))

bind({
  "Page_Down",
  const.mod .. " + mouse_down",
  const.mod .. " + PERIOD",
  const.mod .. " + O",
}, hl.dsp.focus({ workspace = "e+1" }))

-- Switch workspaces
for i = 1, 10 do
  local key = i % 10
  bind(const.mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  bind(const.mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Close active workspace
bind(const.mod .. " + ESCAPE", function()
  ws.close_active_special()
end)

-- Toggle special workspaces

bind(const.mod .. " + W", hl.dsp.workspace.toggle_special(ws.strip_special(wsrule.sws_names.general)))
bind(const.mod .. " + SHIFT + W", hl.dsp.window.move({ workspace = wsrule.sws_names.general }))

bind(const.mod .. " + C", hl.dsp.workspace.toggle_special(ws.strip_special(wsrule.sws_names.llm)))
bind(const.mod .. " + SHIFT + C", hl.dsp.window.move({ workspace = wsrule.sws_names.llm }))

bind(const.mod .. " + P", hl.dsp.workspace.toggle_special(ws.strip_special(wsrule.sws_names.media)))
bind(const.mod .. " + SHIFT + P", hl.dsp.window.move({ workspace = wsrule.sws_names.media }))

bind(const.mod .. " + grave", hl.dsp.workspace.toggle_special(ws.strip_special(wsrule.sws_names.minimize)))
bind(const.mod .. " + X", hl.dsp.window.move({ workspace = wsrule.sws_names.minimize }))
bind(const.mod .. " + SHIFT + grave", hl.dsp.window.move({ workspace = wsrule.sws_names.minimize }))
