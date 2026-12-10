### All my configurations and scripts in a single repo.

_This is the result of hundreds of hours in front of my computer._

> NixOS + Home Manager (flake-based)

![something](assets/screenshot_2026-11-10_19-08-59.png)

![neovim](assets/screenshot_2026-12-10_20-29-24.png)

### Stack

- OS: NixOS
- Compositor: Hyprland
- Editor: Neovim
- Shell: Zsh
- Terminal: Kitty + Tmux

### Structure

```
.
├── flake.nix                NixOS + Home Manager entry
├── home.nix                 Home Manager entry
├── nixos/                   Host config + hardware config (system wide)
├── modules/                 Nix modules (user wide)
│   ├── styling/             Fonts, theme, cursor
│   ├── desktop/             Packages, programs, services
│   ├── dev/                 Languages, LSPs, formatters, linters, tools
│   └── home/                Env vars, paths, symlinks, MIME
├── configs/                 Dotfiles, symlinked into ~ (not nixified :/)
│   ├── zsh/                 .zshrc, prompt, plugins, aliases, etc.
│   ├── tmux/                .tmux.conf
│   ├── kitty/               kitty.conf + theme
│   ├── hypr/                Hyprland (Lua)
│   │   ├── hyprland.lua     Entry point; loads the folders below
│   │   ├── system/          Env, events, monitors, input, permissions
│   │   ├── appearance/      General, layout, window/workspace rules, animations
│   │   ├── keybind/         Keys, apps, windows, workspaces, submaps
│   │   ├── util/            Shared helpers (bind, workspace, notify, etc.)
│   │   └── *.conf           Idle, lock, paper, sunset, xdg portal
│   ├── nvim/                Neovim (NvChad + Lazy)
│   │   ├── init.lua         Entry point; bootstrap lazy, load configs
│   │   ├── lua/chadrc.lua   Theme/UI config
│   │   ├── lua/configs/     Options, autocmds, cmds, highlights, mappings/,
│   │   │                    servers/, debuggers/, llm/
│   │   ├── lua/plugins/     One file per plugin
│   │   └── lua/utils/       Helper modules
│   └── yazi/, waybar/,      Other app configs
│       quickshell/(WIP),
│       swaync/, rofi/,
│       opencode/, vimiumc/, etc.
├── checks.nix,              Format + lint checks
├── devshell.nix             Dev shell/environment
├── scripts/                 Helper scripts
└── assets/                  Wallpapers, screenshots
```
