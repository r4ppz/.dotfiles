local M = {}

hl.config({
  layout = {
    single_window_aspect_ratio = { 0, 0 },
    single_window_aspect_ratio_tolerance = 0.1,
  },

  general = {
    layout = "master",
  },

  dwindle = {
    preserve_split = true,
    force_split = 2,
    split_bias = 1,
  },

  master = {
    new_status = "slave",
    mfact = 0.66,
  },

  scrolling = {
    fullscreen_on_one_column = true,
    direction = "right",
    column_width = 0.9,
    -- focus_fit_method = 0,
  },
})

return M
