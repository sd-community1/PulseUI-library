<p align="center"><img src="assets/hero.png" alt="PulseUI" width="100%"></p>

# PulseUI

A modern, dark/light Roblox UI library for script hubs. Tabs, sections, toggles, sliders, dropdowns, multi-select,
keybinds, color pickers, stacked notifications (top-right), config save/load, and **142 bold, rounded icons**
drawn specifically for it.

> Version 1.0.0 - MIT licensed. Icons are original artwork released under the same license.

## Install

```lua
local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()
```

Replace `YOUR_USER` with the GitHub account that hosts this repo, **and pin a tag** (`v1.0.0`) instead of `main`
so that a later change can never break or alter your script. Before using it, edit one line near the top of
`PulseUI.lua` (`PulseUI.BaseUrl`) so it points to the same repo/tag; the icon sheet is downloaded from there.
You can also override it at runtime without editing the file:

```lua
getgenv().PULSEUI_BASE = "https://raw.githubusercontent.com/YOUR_USER/PulseUI/v1.0.0/"
```

## Quick start

```lua
local Win = PulseUI.CreateWindow({ Title = "My Script", Icon = "sparkles", Theme = "Obsidian", Folder = "MyScript" })
local Tab = Win:AddTab("Main", "home")
local Sec = Tab:Section("General", "Left")      -- "Left" or "Right" column
Sec:Toggle("Enabled", true, function(v) print(v) end, "enabled")
Win:Notify("Loaded", 4, "info", "My Script")
```

See `examples/Example.lua` for every component.

## API

**PulseUI.CreateWindow(opts)** - `Title`, `Icon` (icon name), `Theme` (`Obsidian` | `Graphite` | `Magenta` | `Paper`),
`Folder` (config folder), `ToggleKey` (KeyCode), `OnClose` (function), `CloseBody` (text of the close dialog).

**Window** `Win:AddTab(name, icon, bottom?)` - `Win:Notify(text, seconds, "info"|"warning", title?)` -
`Win:SetPreset(name)` - `Win:SetColor(key, Color3)` - `Win:SaveConfig(name)` - `Win:LoadConfig(name)` -
`Win:ListConfigs()` - `Win:DeleteConfig(name)` - `Win:SetVisible(bool)` - `Win:Toggle()` - `Win:Destroy()`.

**Tab** `Tab:Section(title, "Left"|"Right")`

**Section** (the last argument `flag` is optional; flagged controls are saved/loaded with configs)

| Call | Notes |
| --- | --- |
| `Toggle(text, default, cb, flag)` | returns `{ Set, Get }` |
| `Slider(text, min, max, default, cb, {step=, suffix=}, flag)` | |
| `Dropdown(text, values, default, cb, flag)` | single choice |
| `MultiSelect(text, items, state, cb(name, on), flag)` | collapsible list of toggles, with All/None |
| `Buttons({ {text, cb, icon, danger?}, ... })` / `Button(text, cb, icon, danger)` | |
| `Info(text, value)` | returns `{ Set }` for live values |
| `Paragraph(text)` - `TextBox(text, placeholder, cb)` - `Keybind(text, default, cb, flag)` - `ColorPicker(text, default, cb, flag)` | |

**Icons** `PulseUI.HasIcon(name)` - `PulseUI.IconNames()` - `PulseUI.RegisterIcon(name, "rbxassetid://...", rectOffset?, rectSize?)`.
Use any name below as the `icon` argument. Icons are white and automatically follow the theme colors.

## Icon loading (how it works, and what if it fails)

1. On load the library downloads `icons/sheet.png` once and caches it (`PulseUI/icons_r1.png`) using `writefile`, then
   loads it with `getcustomasset`. Later runs read the cache and make no network request.
2. If your executor lacks `HttpGet`, `writefile` or `getcustomasset`, icons are replaced by simple text glyphs. The UI
   still works.
3. Alternatively upload `icons/sheet.png` to Roblox yourself and set `getgenv().PULSEUI_ICON_ASSET = "rbxassetid://ID"`
   *before* loading the library.

## Security note for users

Loading a script with `loadstring(game:HttpGet(...))` runs whatever is at that URL. Use a **tag** (not `main`), read the
code first, and never run it from a repo you do not trust. This library makes no network request except the icon sheet.

## Repo layout

```
PulseUI.lua            the library (single file)
icons/sheet.png        64px sprite sheet, 15 columns
icons/png/*.png        every icon, 64x64, white on transparent
icons/preview.png      contact sheet
tools/build_icons.py   draws the new icons and rebuilds the sheet (needs Pillow)
tools/build_brand.py   builds logo, banner and hero images
examples/Example.lua   all components
assets/                logo.svg/png, logo-wordmark.png, banner.png, hero.png
```

## Adding or changing icons

Edit `tools/build_icons.py` (each icon is a few lines of geometry on a 24x24 grid, solid bold style), run
`python3 tools/build_icons.py`, then paste the new content of `icons/index.lua.txt` into the `ICON_POS` table in
`PulseUI.lua` and bump `ICON_REV` so users' caches refresh.

## Icons (142)

`activity`  `archive`  `arrow-down`  `arrow-left`  `arrow-right`  `arrow-up`  `bar-chart`  `battery`  `bell`  `bell-ring`  `bomb`  `bookmark`  `box`  `bug`  `calendar`  `camera`  `check`  `chevron-down`  `chevron-left`  `chevron-right`  `chevron-up`  `chevrons-up-down`  `circle-alert`  `circle-check`  `circle-help`  `circle-x`  `clipboard`  `clock`  `cloud`  `code`  `coins`  `compass`  `copy`  `cpu`  `crosshair`  `crown`  `crucifix`  `database`  `dice`  `doors-logo`  `doors-logo-16`  `download`  `eraser`  `external-link`  `eye`  `eye-off`  `file`  `file-code`  `file-text`  `filter`  `flag`  `flame`  `flask`  `folder`  `folder-open`  `gamepad`  `gauge`  `gem`  `ghost`  `globe`  `globe-16`  `grid`  `headphones`  `heart`  `home`  `hourglass`  `image`  `info`  `key`  `layers`  `layout-dashboard`  `link`  `list`  `loader`  `lock`  `log-out`  `mail`  `map-pin`  `maximize`  `maximize-2`  `menu`  `message-circle`  `mic`  `minimize`  `minus`  `minus-circle`  `moon`  `more-horizontal`  `more-vertical`  `move`  `music`  `paintbrush`  `palette`  `pause`  `pencil`  `pie-chart`  `play`  `plus`  `plus-circle`  `power`  `redo`  `refresh-cw`  `rocket`  `save`  `scan-eye`  `search`  `send`  `settings`  `share`  `shield`  `shield-check`  `siren`  `skull`  `sliders`  `smile`  `sparkles`  `star`  `stop`  `sun`  `sword`  `tag`  `target`  `terminal`  `timer`  `toggle-left`  `toggle-right`  `trash`  `triangle-alert`  `trophy`  `undo`  `unlock`  `upload`  `user`  `user-plus`  `users`  `video`  `volume`  `volume-x`  `wifi`  `wrench`  `x`  `zap`
