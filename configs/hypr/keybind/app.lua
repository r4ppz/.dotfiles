local bin = require("util.bin")
local submap = require("util.submap")
local bind = require("util.bind")

bind({
  "SUPER + RETURN",
  "SUPER + T",
}, hl.dsp.exec_cmd(bin.apps.terminal))

bind({
  "SUPER + SLASH",
  "ALT + SHIFT + S",
}, hl.dsp.exec_cmd(bin.scripts.websearch))

bind("SUPER + E", hl.dsp.exec_cmd(bin.apps.filemanager_gui))
bind("SUPER + L", hl.dsp.exec_cmd(bin.apps.lockscreen))
bind("SUPER + SHIFT + N", hl.dsp.exec_cmd(bin.apps.notifpanel))

bind("SUPER + SHIFT + RETURN", hl.dsp.exec_cmd(bin.apps.terminal .. " -e zsh -lic 't'", { tag = "+mainTmux" }))

bind(
  "ALT + SHIFT + E",
  hl.dsp.exec_cmd(
    bin.apps.terminal
      .. " -e zsh -lic 'exec pi --no-tools --no-session \"explain this in simple words, do not use analogies:\n$(wl-paste -n)\"'",
    { tag = "+pi" }
  )
)

bind(
  "ALT + SHIFT + C",
  hl.dsp.exec_cmd(bin.apps.terminal .. " -e zsh -lic 'exec pi --no-session --no-tools'", { tag = "+pi" })
)

bind(
  "SUPER + SHIFT + E",
  hl.dsp.exec_cmd(bin.apps.terminal .. " -e --class filemanager_tui " .. bin.apps.filemanager_tui)
)

bind("SUPER + SHIFT + V", hl.dsp.exec_cmd(bin.apps.terminal .. " -d ~/.dotfiles --class dotfiles " .. bin.apps.editor))

bind(
  "SUPER + SHIFT + B",
  hl.dsp.exec_cmd([[
  if systemctl --user is-active --quiet waybar.service; then
      systemctl --user stop --now waybar.service
  else
      systemctl --user start --now waybar.service
  fi
]])
)

bind("SUPER + SPACE", function()
  M.enter("Applications", true)
end)

hl.define_submap("Applications", "reset", function()
  -- web apps
  submap.bind_site(bin.apps.browser, "M", bin.websites.mail)
  submap.bind_site(bin.apps.browser, "E", bin.websites.getemoji)
  submap.bind_site(bin.apps.browser, "G", bin.websites.gdocs)
  submap.bind_site(bin.apps.browser, "W", bin.websites.wikipedia)

  -- layer apps
  bind({ "SUPER + SPACE", "SPACE" }, hl.dsp.exec_cmd(bin.scripts.launcher))
  bind({ "SUPER + P", "P" }, hl.dsp.exec_cmd(bin.scripts.powermenu))
  bind({ "SUPER + L", "L" }, hl.dsp.exec_cmd(bin.apps.lockscreen))

  -- native apps
  bind({ "SUPER + V", "V" }, hl.dsp.exec_cmd(bin.apps.ide))
  bind({ "SUPER + C", "C" }, hl.dsp.exec_cmd(bin.apps.calendar))

  -- TUI apps
  bind({
    "SUPER + T",
    "T",
  }, hl.dsp.exec_cmd(bin.apps.terminal .. " -e --class taskmanager " .. bin.apps.taskmanager))

  bind({
    "SUPER + N",
    "N",
  }, hl.dsp.exec_cmd(bin.apps.terminal .. " -e --class network " .. bin.apps.network))

  bind({
    "SUPER + B",
    "B",
  }, hl.dsp.exec_cmd(bin.apps.terminal .. " -e --class bluetooth " .. bin.apps.bluetooth))

  bind({
    "SUPER + S",
    "S",
  }, hl.dsp.exec_cmd(bin.apps.terminal .. " -e --class speedtest " .. bin.apps.speedtest))

  bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))
end)

bind("SUPER + A", function()
  submap.enter("AI Slop", true)
end)

hl.define_submap("AI Slop", "reset", function()
  submap.bind_site(bin.apps.browser, "V", bin.websites.microsoft_copilot)
  submap.bind_site(bin.apps.browser, "K", bin.websites.kimi)
  submap.bind_site(bin.apps.browser, "X", bin.websites.github_copilot)
  submap.bind_site(bin.apps.browser, "C", bin.websites.chatgpt)
  submap.bind_site(bin.apps.browser, "P", bin.websites.perplexity)
  submap.bind_site(bin.apps.browser, "G", bin.websites.gemini)
  submap.bind_site(bin.apps.browser, "D", bin.websites.deepseek)
  submap.bind_site(bin.apps.browser, "N", bin.websites.notebooklm)
  submap.bind_site(bin.apps.browser, "Q", bin.websites.qwen)
  submap.bind_site(bin.apps.browser, "H", bin.websites.huggingface)
  submap.bind_site(bin.apps.browser, "O", bin.websites.duckduckgo)
  submap.bind_site(bin.apps.browser, "A", bin.websites.claude)
  submap.bind_site(bin.apps.browser, "M", bin.websites.meta)
  submap.bind_site(bin.apps.browser, "S", bin.websites.googleaistudio)
  submap.bind_site(bin.apps.browser, "Z", bin.websites.zai)
  submap.bind_site(bin.apps.browser, "L", bin.websites.lumo)
  submap.bind_site(bin.apps.browser, "R", bin.websites.google_search)

  bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))
end)

bind("SUPER + D", function()
  submap.enter("Dev Tools", true)
end)

hl.define_submap("Dev Tools", "reset", function()
  submap.bind_site(bin.apps.browser, "G", bin.websites.github)
  submap.bind_site(bin.apps.browser, "A", bin.websites.cloudflare)
  submap.bind_site(bin.apps.browser, "R", bin.websites.coderabbit)
  submap.bind_site(bin.apps.browser, "F", bin.websites.figma)
  submap.bind_site(bin.apps.browser, "D", bin.websites.devdocs)
  submap.bind_site(bin.apps.browser, "W", bin.websites.w3school)
  submap.bind_site(bin.apps.browser, "O", bin.websites.google_cloud)
  submap.bind_site(bin.apps.browser, "E", bin.websites.react_aria)
  submap.bind_site(bin.apps.browser, "H", bin.websites.hl_wiki)
  submap.bind_site(bin.apps.browser, "S", bin.websites.qs_wiki)
  submap.bind_site(bin.apps.browser, "Q", bin.websites.qml_wiki)
  submap.bind_site(bin.apps.browser, "V", bin.websites.nvim_docs)
  submap.bind_site(bin.apps.browser, "B", bin.websites.codeberg)
  submap.bind_site(bin.apps.browser, "Z", bin.websites.zig)
  submap.bind_site(bin.apps.browser, "L", bin.websites.leetcode)
  submap.bind_site(bin.apps.browser, "X", bin.websites.learnxinyminutes)
  submap.bind_site(bin.apps.browser, "T", bin.websites.picoctf)
  submap.bind_site(bin.apps.browser, "C", bin.websites.oklch)

  bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))
end)

bind("SUPER + N", function()
  submap.enter("Nix", true)
end)

hl.define_submap("Nix", "reset", function()
  submap.bind_site(bin.apps.browser, "P", bin.websites.nixos_pkg)
  submap.bind_site(bin.apps.browser, "O", bin.websites.nixos_opt)
  submap.bind_site(bin.apps.browser, "N", bin.websites.noggle)
  submap.bind_site(bin.apps.browser, "W", bin.websites.nixos_wiki)
  submap.bind_site(bin.apps.browser, "S", bin.websites.channel_status)
  submap.bind_site(bin.apps.browser, "T", bin.websites.nixpkg_traker)

  bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))
end)

bind("SUPER + M", function()
  submap.enter("Media", true)
end)

hl.define_submap("Media", "reset", function()
  submap.bind_site(bin.apps.browser, "A", bin.websites.annas_archive)
  submap.bind_site(bin.apps.browser, "Y", bin.websites.youtube)
  submap.bind_site(bin.apps.browser, "F", bin.websites.facebook)
  submap.bind_site(bin.apps.browser, "N", bin.websites.news)
  submap.bind_site(bin.apps.browser, "S", bin.websites.spotify)
  submap.bind_site(bin.apps.browser, "M", bin.websites.ytmusic)
  submap.bind_site(bin.apps.browser, "V", bin.websites.movie)
  submap.bind_site(bin.apps.browser, "G", bin.websites.manga)
  submap.bind_site(bin.apps.browser, "I", bin.websites.medium)
  submap.bind_site(bin.apps.browser, "P", bin.websites.psypost)
  submap.bind_site(bin.apps.browser, "R", bin.websites.reddit)
  submap.bind_site(bin.apps.browser, "D", bin.websites.discord)

  bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))
end)

bind("SUPER + S", function()
  M.enter("School", true)
end)

hl.define_submap("School", "reset", function()
  submap.bind_site(bin.apps.browser_school, "C", bin.websites.classroom)
  submap.bind_site(bin.apps.browser_school, "M", bin.websites.mail)
  submap.bind_site(bin.apps.browser_school, "O", bin.websites.olsis)
  submap.bind_site(bin.apps.browser_school, "D", bin.websites.drive)
  submap.bind_site(bin.apps.browser_school, "G", bin.websites.gdocs)
  submap.bind_site(bin.apps.browser_school, "A", bin.websites.claude)

  bind("SUPER + S", hl.dsp.exec_cmd(bin.apps.browser_school))

  bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))
end)
