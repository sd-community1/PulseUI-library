<p align="center"><img src="assets/hero.png" alt="PulseUI" width="100%"></p>

# PulseUI

A modern Roblox UI library for script hubs: tabs, sections, toggles, sliders, dropdowns, multi-select lists, keybinds,
color pickers, stacked notifications, config save/load, four built-in themes and **142 bold, rounded icons** drawn
for it. One Lua file, no dependencies.

`v1.0.0` &middot; MIT license &middot; [Documentation](https://sd-community1.github.io/PulseUI-library/)

## Install

```lua
local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()
```

## Quick start

```lua
local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()

local Win = PulseUI.CreateWindow({
    Title = "My Script",
    Icon = "sparkles",          -- any icon name from the list below
    Theme = "Obsidian",         -- Obsidian | Graphite | Magenta | Paper
    Folder = "MyScript",        -- config folder inside the executor workspace
})

local Tab = Win:AddTab("Main", "home")
local Sec = Tab:Section("General", "Left")          -- "Left" or "Right" column

Sec:Toggle("Enabled", true, function(v) print("enabled", v) end, "enabled")
Sec:Slider("Speed", 1, 100, 16, function(v) print(v) end, { step = 1, suffix = " sps" }, "speed")
Sec:Button("Say hi", function() Win:Notify("Hello!", 4, "info", "My Script") end, "bell")
```

A complete demo of every component is in [`examples/Example.lua`](examples/Example.lua).

## API

### `PulseUI.CreateWindow(opts)`

| Option | Type | Description |
| --- | --- | --- |
| `Title` | string | Window title (default `"PulseUI"`) |
| `Icon` | string | Icon shown next to the title (default `"sparkles"`) |
| `Theme` | string | `Obsidian`, `Graphite`, `Magenta` or `Paper` |
| `Folder` | string | Folder used to store configs (default `"PulseUI"`) |
| `ToggleKey` | `Enum.KeyCode` | Key that shows/hides the window |
| `OnClose` | function | Called when the user closes the window |
| `CloseBody` | string | Text of the "close?" confirmation dialog |

### Window

| Call | Description |
| --- | --- |
| `Win:AddTab(name, icon, bottom?)` | Adds a tab (`bottom = true` pins it to the bottom of the sidebar) |
| `Win:Notify(text, seconds, kind, title?)` | Toast in the top-right corner. `kind` is `"info"` or `"warning"` |
| `Win:SetPreset(name)` / `Win:SetColor(key, Color3)` | Change theme or a single theme color |
| `Win:SaveConfig(name)` / `Win:LoadConfig(name)` / `Win:ListConfigs()` | Config handling for flagged controls |
| `Win:Destroy()` | Remove the interface |

### Tab and section controls

`Tab:Section(title, "Left" | "Right")` returns a section. The last argument `flag` of each control is optional;
flagged controls are saved and restored with configs.

| Control | Signature |
| --- | --- |
| Toggle | `Toggle(text, default, callback, flag)` |
| Slider | `Slider(text, min, max, default, callback, { step =, suffix = }, flag)` |
| Dropdown | `Dropdown(text, values, default, callback, flag)` |
| MultiSelect | `MultiSelect(text, items, state, callback(name, on), flag)` &mdash; collapsible list with All / None |
| Buttons | `Buttons({ { text, callback, icon, danger? }, ... })` and `Button(text, callback, icon, danger?)` |
| Info | `Info(text, value)` &mdash; returns an object with `:Set(value)` |
| Paragraph / TextBox | `Paragraph(text)` / `TextBox(text, placeholder, callback)` |
| Keybind / ColorPicker | `Keybind(text, default, callback, flag)` / `ColorPicker(text, default, callback, flag)` |

### Icons

```lua
PulseUI.HasIcon("sparkles")          --> true
PulseUI.IconNames()                  --> sorted list of all icon names
PulseUI.RegisterIcon("mine", "rbxassetid://123456")   -- add your own icon
```

Icons are white glyphs and follow the theme colors automatically.

## How icons are loaded

1. On first run the library downloads `icons/sheet.png` from
   `https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/icons/sheet.png`
   and caches it in the executor workspace (`PulseUI/icons_r1.png`) with `writefile`. Later runs use the cache and make
   no network request.
2. If your executor does not support `HttpGet`, `writefile` or `getcustomasset`, the UI still works and shows simple
   text glyphs instead of icons.
3. Hosting a fork? Point the library to it before loading:
   ```lua
   getgenv().PULSEUI_BASE = "https://raw.githubusercontent.com/<user>/<repo>/refs/heads/main/"
   ```
4. Prefer a Roblox asset? Upload `icons/sheet.png` and set `getgenv().PULSEUI_ICON_ASSET = "rbxassetid://<id>"`
   before loading the library.

### Troubleshooting

- **No icons, only symbols:** your executor is missing one of `HttpGet`, `writefile` or `getcustomasset`, or the sheet
  could not be downloaded. Open the sheet URL above in a browser to check that it loads.
- **Icons look outdated after an update:** delete the `PulseUI` folder in the executor workspace to refresh the cache.

## Security

`loadstring(game:HttpGet(...))` runs whatever is at that URL. Read the code before using any library, and pin a
specific release when you publish your own scripts, for example
`https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/tags/v1.0.0/PulseUI.lua`.
PulseUI makes a single network request: the icon sheet, once.

## Repository layout

```
PulseUI.lua            the library (single file)
icons/sheet.png        64px sprite sheet used by the library
icons/png/             every icon as a separate 64x64 PNG
icons/preview.png      contact sheet of all icons
assets/                logo, app icon, banner and hero images
examples/Example.lua   every component in one window
tools/build_icons.py   draws the icons and rebuilds the sheet (Pillow)
tools/build_brand.py   builds the logo and banner images (Pillow)
```

## Contributing

Bug reports, icon requests and pull requests are welcome. To add or change an icon, edit `tools/build_icons.py`
(each icon is a few lines of geometry on a 24x24 grid), run `python3 tools/build_icons.py`, paste the new contents of
`icons/index.lua.txt` into the `ICON_POS` table in `PulseUI.lua`, and bump `ICON_REV` so cached sheets refresh.

## License

MIT &mdash; see [LICENSE](LICENSE). The icons are original artwork released under the same license.

<details>
<summary>All 142 icons</summary>

<p align="center"><img src="icons/preview.png" alt="Icon preview" width="100%"></p>

`activity` `archive` `arrow-down` `arrow-left` `arrow-right` `arrow-up` `bar-chart` `battery` `bell` `bell-ring` `bomb` `bookmark` `box` `bug` `calendar` `camera` `check` `chevron-down` `chevron-left` `chevron-right` `chevron-up` `chevrons-up-down` `circle-alert` `circle-check` `circle-help` `circle-x` `clipboard` `clock` `cloud` `code` `coins` `compass` `copy` `cpu` `crosshair` `crown` `crucifix` `database` `dice` `doors-logo` `doors-logo-16` `download` `eraser` `external-link` `eye` `eye-off` `file` `file-code` `file-text` `filter` `flag` `flame` `flask` `folder` `folder-open` `gamepad` `gauge` `gem` `ghost` `globe` `globe-16` `grid` `headphones` `heart` `home` `hourglass` `image` `info` `key` `layers` `layout-dashboard` `link` `list` `loader` `lock` `log-out` `mail` `map-pin` `maximize` `maximize-2` `menu` `message-circle` `mic` `minimize` `minus` `minus-circle` `moon` `more-horizontal` `more-vertical` `move` `music` `paintbrush` `palette` `pause` `pencil` `pie-chart` `play` `plus` `plus-circle` `power` `redo` `refresh-cw` `rocket` `save` `scan-eye` `search` `send` `settings` `share` `shield` `shield-check` `siren` `skull` `sliders` `smile` `sparkles` `star` `stop` `sun` `sword` `tag` `target` `terminal` `timer` `toggle-left` `toggle-right` `trash` `triangle-alert` `trophy` `undo` `unlock` `upload` `user` `user-plus` `users` `video` `volume` `volume-x` `wifi` `wrench` `x` `zap`

</details>
