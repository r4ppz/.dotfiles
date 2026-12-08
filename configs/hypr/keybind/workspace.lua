local monitor = require("system.monitor")
local ws = require("util.workspace")
local wsrule = require("appearance.workspacerule")
local bind = require("util.bind")

-- Switch focus between monitors
bind("SUPER + BRACKETLEFT", hl.dsp.focus({ monitor = monitor.external }))
bind("SUPER + BRACKETRIGHT", hl.dsp.focus({ monitor = monitor.internal }))

-- Go to previous workspace
bind("SUPER + TAB", hl.dsp.focus({ workspace = "previous" }))

-- Workspace navigation
bind({
  "Page_Up",
  "SUPER + mouse_up",
  "SUPER + COMMA",
  "SUPER + H",
}, hl.dsp.focus({ workspace = "e-1" }))

bind({
  "Page_Down",
  "SUPER + mouse_down",
  "SUPER + PERIOD",
  "SUPER + L",
}, hl.dsp.focus({ workspace = "e+1" }))

-- Switch workspaces
for i = 1, 10 do
  local key = i % 10
  bind("SUPER + " .. key, hl.dsp.focus({ workspace = i }))
  bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Close active workspace
bind("SUPER + ESCAPE", function()
  ws.close_active_special()
end)

-- Toggle special workspaces

bind("SUPER + G", hl.dsp.workspace.toggle_special(ws.strip_special(wsrule.sws_names.general)))
bind("SUPER + SHIFT + G", hl.dsp.window.move({ workspace = wsrule.sws_names.general }))

bind("SUPER + C", hl.dsp.workspace.toggle_special(ws.strip_special(wsrule.sws_names.llm)))
bind("SUPER + SHIFT + C", hl.dsp.window.move({ workspace = wsrule.sws_names.llm }))

bind("SUPER + P", hl.dsp.workspace.toggle_special(ws.strip_special(wsrule.sws_names.media)))
bind("SUPER + SHIFT + P", hl.dsp.window.move({ workspace = wsrule.sws_names.media }))

bind("SUPER + grave", hl.dsp.workspace.toggle_special(ws.strip_special(wsrule.sws_names.minimize)))
bind("SUPER + X", hl.dsp.window.move({ workspace = wsrule.sws_names.minimize }))
bind("SUPER + SHIFT + grave", hl.dsp.window.move({ workspace = wsrule.sws_names.minimize }))
