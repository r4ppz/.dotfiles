local monitor = require("system.monitor")

hl.config({
  input = {
    kb_layout = "us",
    kb_variant = "",
    kb_model = "",
    kb_options = "",
    kb_rules = "",

    float_switch_override_focus = 0,
    follow_mouse = 1,
    mouse_refocus = true,
    numlock_by_default = false,
    sensitivity = -0.6,

    repeat_delay = 255,
    repeat_rate = 70,

    touchpad = {
      natural_scroll = true,
      disable_while_typing = true,
      scroll_factor = 0.1,
      tap_to_click = false,
    },
  },

  cursor = {
    no_warps = true,
    inactive_timeout = 120,
    no_hardware_cursors = true,
    default_monitor = hl.get_monitor(monitor.external) and monitor.external or monitor.internal,
  },

  binds = {
    drag_threshold = 5,
    scroll_event_delay = 0,
  },
})

hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "workspace",
})
