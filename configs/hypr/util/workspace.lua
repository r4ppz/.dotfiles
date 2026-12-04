local M = {}

function M.strip_special(name)
  local clean = name:gsub("^special:", "")
  return clean
end

function M.close_active_special()
  local active_special = hl.get_active_special_workspace()
  if not active_special then
    return
  end
  local name = M.strip_special(active_special.name)
  hl.dispatch(hl.dsp.workspace.toggle_special(name))
end

function M.get_layout()
  local workspaces = hl.get_active_special_workspace() or hl.get_active_workspace()
  return workspaces and workspaces.tiled_layout
end

function M.has_floating_windows()
  local workspaces = hl.get_active_workspace()
  if not workspaces then
    return false
  end
  local windows = hl.get_workspace_windows(workspaces.id)
  if not windows then
    return false
  end
  for _, win in ipairs(windows) do
    if win.floating then
      return true
    end
  end

  return false
end

return M
