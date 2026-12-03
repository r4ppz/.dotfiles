local M = {}

M.mod = "SUPER"

M.apps = {
  terminal = "kitty",
  browser = "brave-origin",
  browser_school = "helium",
  filemanager_gui = "thunar",
  filemanager_tui = "yazi",
  lockscreen = "hyprlock",
  notifpanel = "swaync-client -t",
  colorpicker = "hyprpicker -a",
  ide = "code",
  editor = "nvim",
  passmanager = "bitwarden",
  taskmanager = "btop",
  musicplayer = "cliamp",
  bluetooth = "bluetui",
  network = "impala",
  calendar = "gsimplecal",
  speedtest = "cloudflare-speed-cli",
}

M.scripts = {
  launcher = "$DOTFILES/configs/rofi/launcher/launcher.sh",
  powermenu = "$DOTFILES/configs/rofi/powermenu/powermenu.sh",
  websearch = "$DOTFILES/configs/rofi/websearch/websearch.sh",
  screenshot = "$DOTFILES/scripts/bin/screenshot.sh",
  ocr = "$DOTFILES/scripts/bin/ocr.sh",
  mediactl = "$DOTFILES/scripts/bin/mediactl.sh",
}

M.websites = {
  -- ai shit
  microsoft_copilot = "https://copilot.microsoft.com/chats/temporary",
  github_copilot = "https://github.com/copilot",
  kimi = "https://www.kimi.com",
  chatgpt = "https://chatgpt.com/?temporary-chat=true",
  perplexity = "https://www.perplexity.ai",
  gemini = "https://gemini.google.com/app",
  deepseek = "https://chat.deepseek.com",
  notebooklm = "https://notebooklm.google.com",
  qwen = "https://chat.qwen.ai/?temporary-chat=true",
  claude = "https://claude.ai",
  huggingface = "https://huggingface.co/chat",
  duckduckgo = "https://duck.ai/chat",
  meta = "https://www.meta.ai",
  googleaistudio = "https://aistudio.google.com",
  zai = "https://chat.z.ai",
  lumo = "https://lumo.proton.me",

  drive = "https://drive.google.com/drive/my-drive",
  mail = "https://mail.google.com",
  getemoji = "https://getemoji.com",
  wikipedia = "https://en.wikipedia.org/wiki/Main_Page",

  -- school
  classroom = "https://classroom.google.com",
  olsis = "https://tsis.assumptiondavao.edu.ph",
  gdocs = "https://docs.google.com/document/u/0/",

  -- media stuff
  reddit = "https://www.reddit.com",
  discord = "https://discord.com/channels/@me",
  annas_archive = "https://annas-archive.pk",
  youtube = "https://www.youtube.com",
  facebook = "https://www.facebook.com/messages",
  news = "https://news.ycombinator.com",
  spotify = "https://open.spotify.com",
  ytmusic = "https://music.youtube.com",
  movie = "https://cinejoy.pk",
  manga = "https://mangakatana.com",
  medium = "https://medium.com",
  psypost = "https://www.psypost.org",

  -- nix stuff
  nixos_wiki = "https://wiki.nixos.org/wiki/NixOS_Wiki",
  nixos_pkg = "https://search.nixos.org/packages?channel=unstable",
  nixos_opt = "https://search.nixos.org/options?channel=unstable",
  noggle = "https://noogle.dev",
  channel_status = "https://status.nixos.org",
  nixpkg_traker = "https://nixpkgs-tracker.ocfox.me",

  picoctf = "https://learn.cylabacademy.org/dashboard",

  -- dev stuff

  codeberg = "https://codeberg.org",
  github = "https://github.com/r4ppz",
  devdocs = "https://devdocs.io",
  coderabbit = "https://app.coderabbit.ai/wizard",
  figma = "https://www.figma.com",
  vercel = "https://vercel.com/r4ppz",
  cloudflare = "https://dash.cloudflare.com",
  w3school = "https://www.w3schools.com",
  google_cloud = "https://console.cloud.google.com/apis",
  leetcode = "https://leetcode.com",
  oklch = "https://www.oklch.co/generator",

  hl_wiki = "https://wiki.hypr.land",
  qs_wiki = "https://quickshell.org/docs/v0.3.2/types",
  qml_wiki = "https://doc.qt.io/qt-6/reference-overview.html",
  nvim_docs = "https://neovim.io/doc",
  zig = "https://ziglang.org/documentation/0.16.0/",
  react_aria = "https://react-aria.adobe.com/getting-started",
  learnxinyminutes = "https://learnxinyminutes.com",
}

return M
