local monitor = require("system.monitor")

local M = {}

M.sws_names = {
  media = "special:media",
  llm = "special:llm",
  general = "special:general",
  minimize = "special:minimize",
}

-- workspaces with custom layouts

hl.workspace_rule({
  workspace = "4",
  layout = "scrolling",
})

hl.workspace_rule({
  workspace = "3",
  layout = "scrolling",
})

-- Special workspaces

hl.workspace_rule({
  monitor = hl.get_monitor(monitor.external) and monitor.external or monitor.internal,
  workspace = M.sws_names.general,
  gaps_in = 3,
  gaps_out = {
    top = 180,
    right = 350,
    bottom = 180,
    left = 350,
  },
})

hl.workspace_rule({
  monitor = hl.get_monitor(monitor.external) and monitor.external or monitor.internal,
  workspace = M.sws_names.llm,
  gaps_in = 3,
  gaps_out = {
    top = 200,
    bottom = 200,
    right = 390,
    left = 390,
  },
  layout = "scrolling",
  layout_opts = {
    -- These are not working, but I wish they were
    column_width = 1,
    focus_fit_method = 0,
  },
})

hl.workspace_rule({
  monitor = hl.get_monitor(monitor.external) and monitor.external or monitor.internal,
  workspace = M.sws_names.media,
  gaps_in = 3,
  gaps_out = {
    top = 180,
    right = 350,
    bottom = 180,
    left = 350,
  },
  layout = "scrolling",
})

hl.workspace_rule({
  monitor = hl.get_monitor(monitor.external) and monitor.external or monitor.internal,
  workspace = M.sws_names.minimize,
  gaps_in = 2,
  gaps_out = {
    top = 5,
    right = 5,
    bottom = 5,
    left = 5,
  },
  border_size = 0,
  layout = "dwindle",
})

return M
