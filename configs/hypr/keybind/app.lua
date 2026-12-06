local bin = require("util.bin")
local submap = require("util.submap")
local bind = require("util.bind")

bind({
  "SUPER + RETURN",
  "SUPER + T",
}, hl.dsp.exec_cmd(bin.app.terminal))

bind({
  "SUPER + SLASH",
  "ALT + SHIFT + S",
}, hl.dsp.exec_cmd(bin.script.websearch))

bind("SUPER + E", hl.dsp.exec_cmd(bin.app.filemanager_gui))
bind("SUPER + L", hl.dsp.exec_cmd(bin.app.lockscreen))
bind("SUPER + N", hl.dsp.exec_cmd(bin.app.notifpanel))

bind(
  "SUPER + B",
  hl.dsp.exec_cmd([[
  if systemctl --user is-active --quiet waybar.service; then
      systemctl --user stop --now waybar.service
  else
      systemctl --user start --now waybar.service
  fi
]])
)

bind("SUPER + SHIFT + RETURN", hl.dsp.exec_cmd(bin.app.terminal .. " -e zsh -lic 't'", { tag = "+mainTmux" }))
bind("SUPER + SHIFT + D", hl.dsp.exec_cmd(bin.app.terminal .. " -e --class concord zsh -lic 'concord'"))
bind(
  "SUPER + SHIFT + E",
  hl.dsp.exec_cmd(bin.app.terminal .. " -e --class filemanager_tui " .. bin.app.filemanager_tui)
)
bind("SUPER + SHIFT + V", hl.dsp.exec_cmd(bin.app.terminal .. " -d ~/.dotfiles --class dotfiles " .. bin.app.editor))

bind(
  "ALT + SHIFT + E",
  hl.dsp.exec_cmd(
    bin.app.terminal
      .. " -e zsh -lic 'exec pi --no-tools --no-session \"explain this in simple words, do not use analogies:\n$(wl-paste -n)\"'",
    { tag = "+pi" }
  )
)
bind(
  "ALT + SHIFT + C",
  hl.dsp.exec_cmd(bin.app.terminal .. " -e zsh -lic 'exec pi --no-session --no-tools'", { tag = "+pi" })
)

-- Submaps

bind("SUPER + SPACE", function()
  M.enter("Applications", true)
end)

hl.define_submap("Applications", "reset", function()
  -- web apps
  submap.bind_site(bin.app.browser, "M", bin.website.mail)
  submap.bind_site(bin.app.browser, "E", bin.website.getemoji)
  submap.bind_site(bin.app.browser, "G", bin.website.gdocs)
  submap.bind_site(bin.app.browser, "W", bin.website.wikipedia)

  -- layer apps
  bind({ "SUPER + SPACE", "SPACE" }, hl.dsp.exec_cmd(bin.script.launcher))
  bind({ "SUPER + P", "P" }, hl.dsp.exec_cmd(bin.script.powermenu))
  bind({ "SUPER + L", "L" }, hl.dsp.exec_cmd(bin.app.lockscreen))

  -- native apps
  bind({ "SUPER + V", "V" }, hl.dsp.exec_cmd(bin.app.ide))
  bind({ "SUPER + C", "C" }, hl.dsp.exec_cmd(bin.app.calendar))

  -- TUI apps
  bind({
    "SUPER + T",
    "T",
  }, hl.dsp.exec_cmd(bin.app.terminal .. " -e --class taskmanager " .. bin.app.taskmanager))

  bind({
    "SUPER + N",
    "N",
  }, hl.dsp.exec_cmd(bin.app.terminal .. " -e --class network " .. bin.app.network))

  bind({
    "SUPER + B",
    "B",
  }, hl.dsp.exec_cmd(bin.app.terminal .. " -e --class bluetooth " .. bin.app.bluetooth))

  bind({
    "SUPER + S",
    "S",
  }, hl.dsp.exec_cmd(bin.app.terminal .. " -e --class speedtest " .. bin.app.speedtest))

  bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))
end)

bind("SUPER + A", function()
  submap.enter("AI Slop", true)
end)

hl.define_submap("AI Slop", "reset", function()
  submap.bind_site(bin.app.browser, "V", bin.website.microsoft_copilot)
  submap.bind_site(bin.app.browser, "X", bin.website.github_copilot)
  submap.bind_site(bin.app.browser, "C", bin.website.chatgpt)
  submap.bind_site(bin.app.browser, "P", bin.website.perplexity)
  submap.bind_site(bin.app.browser, "I", bin.website.gemini)
  submap.bind_site(bin.app.browser, "D", bin.website.deepseek)
  submap.bind_site(bin.app.browser, "N", bin.website.notebooklm)
  submap.bind_site(bin.app.browser, "Q", bin.website.qwen)
  submap.bind_site(bin.app.browser, "H", bin.website.huggingface)
  submap.bind_site(bin.app.browser, "O", bin.website.duckduckgo)
  submap.bind_site(bin.app.browser, "A", bin.website.claude)
  submap.bind_site(bin.app.browser, "M", bin.website.meta)
  submap.bind_site(bin.app.browser, "S", bin.website.googleaistudio)
  submap.bind_site(bin.app.browser, "Z", bin.website.zai)
  submap.bind_site(bin.app.browser, "L", bin.website.lumo)
  submap.bind_site(bin.app.browser, "G", bin.website.google_search)

  bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))
end)

bind("SUPER + D", function()
  submap.enter("Dev Tools", true)
end)

hl.define_submap("Dev Tools", "reset", function()
  submap.bind_site(bin.app.browser, "G", bin.website.github)
  submap.bind_site(bin.app.browser, "A", bin.website.cloudflare)
  submap.bind_site(bin.app.browser, "R", bin.website.coderabbit)
  submap.bind_site(bin.app.browser, "F", bin.website.figma)
  submap.bind_site(bin.app.browser, "D", bin.website.devdocs)
  submap.bind_site(bin.app.browser, "W", bin.website.w3school)
  submap.bind_site(bin.app.browser, "O", bin.website.google_cloud)
  submap.bind_site(bin.app.browser, "E", bin.website.react_aria)
  submap.bind_site(bin.app.browser, "H", bin.website.hl_wiki)
  submap.bind_site(bin.app.browser, "S", bin.website.qs_wiki)
  submap.bind_site(bin.app.browser, "Q", bin.website.qml_wiki)
  submap.bind_site(bin.app.browser, "V", bin.website.nvim_docs)
  submap.bind_site(bin.app.browser, "B", bin.website.codeberg)
  submap.bind_site(bin.app.browser, "Z", bin.website.zig)
  submap.bind_site(bin.app.browser, "L", bin.website.leetcode)
  submap.bind_site(bin.app.browser, "X", bin.website.learnxinyminutes)
  submap.bind_site(bin.app.browser, "T", bin.website.picoctf)
  submap.bind_site(bin.app.browser, "C", bin.website.oklch)

  -- Nested submap

  bind("SUPER + N", function()
    submap.enter("Nix", true)
  end)

  hl.define_submap("Nix", "reset", function()
    submap.bind_site(bin.app.browser, "P", bin.website.nixos_pkg)
    submap.bind_site(bin.app.browser, "O", bin.website.nixos_opt)
    submap.bind_site(bin.app.browser, "N", bin.website.noggle)
    submap.bind_site(bin.app.browser, "W", bin.website.nixos_wiki)
    submap.bind_site(bin.app.browser, "S", bin.website.channel_status)
    submap.bind_site(bin.app.browser, "T", bin.website.nixpkg_traker)

    bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))
  end)

  bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))
end)

bind("SUPER + M", function()
  submap.enter("Media", true)
end)

hl.define_submap("Media", "reset", function()
  submap.bind_site(bin.app.browser, "A", bin.website.annas_archive)
  submap.bind_site(bin.app.browser, "Y", bin.website.youtube)
  submap.bind_site(bin.app.browser, "F", bin.website.facebook)
  submap.bind_site(bin.app.browser, "N", bin.website.news)
  submap.bind_site(bin.app.browser, "S", bin.website.spotify)
  submap.bind_site(bin.app.browser, "M", bin.website.ytmusic)
  submap.bind_site(bin.app.browser, "V", bin.website.movie)
  submap.bind_site(bin.app.browser, "G", bin.website.manga)
  submap.bind_site(bin.app.browser, "I", bin.website.medium)
  submap.bind_site(bin.app.browser, "P", bin.website.psypost)
  submap.bind_site(bin.app.browser, "R", bin.website.reddit)
  submap.bind_site(bin.app.browser, "D", bin.website.discord)

  bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))
end)

bind("SUPER + S", function()
  M.enter("School", true)
end)

hl.define_submap("School", "reset", function()
  submap.bind_site(bin.app.browser_school, "C", bin.website.classroom)
  submap.bind_site(bin.app.browser_school, "M", bin.website.mail)
  submap.bind_site(bin.app.browser_school, "O", bin.website.olsis)
  submap.bind_site(bin.app.browser_school, "D", bin.website.drive)
  submap.bind_site(bin.app.browser_school, "G", bin.website.gdocs)
  submap.bind_site(bin.app.browser_school, "A", bin.website.claude)

  bind("SUPER + S", hl.dsp.exec_cmd(bin.app.browser_school))

  bind({ "catchall", "ESCAPE" }, hl.dsp.submap("reset"))
end)
