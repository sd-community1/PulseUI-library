---
title: Icons
group: Core
order: 6
slug: icons
description: Searchable gallery of all 142 PulseUI icons, plus usage, HasIcon, RegisterIcon, loading and fallback behavior.
---
PulseUI ships **142** solid, bold, rounded icons. They are white glyphs that follow the theme colors. Click an icon to copy its name.

:::gallery
:::

## Use an icon

Pass the name wherever an icon is accepted: `CreateWindow` (`Icon`), `Win:AddTab`, and `Buttons` / `Button`.

```lua
{{install}}

local Win = PulseUI.CreateWindow({ Title = "Icons", Icon = "rocket", Folder = "IconsDemo" })
local Sec = Win:AddTab("Main", "home"):Section("Demo", "Left")
Sec:Button("Settings", function() end, "settings")
```

## Functions

```lua
PulseUI.HasIcon("sparkles")   --> true
PulseUI.IconNames()           --> sorted list of every icon name
PulseUI.RegisterIcon("mine", "rbxassetid://123456")
```

`HasIcon` also accepts aliases. These alternate names point to a built-in icon:

| Alias | Icon |
| --- | --- |
| `door-open` | `doors-logo` |
| `alert-triangle` | `triangle-alert` |
| `close` | `x` |
| `gear` | `settings` |
| `trash-2` | `trash` |
| `alert-circle` | `circle-alert` |
| `help-circle` | `circle-help` |
| `check-circle` | `circle-check` |
| `x-circle` | `circle-x` |

Icons at 20 px or smaller use the `-16` version when one exists (`doors-logo-16`, `globe-16`).

## RegisterIcon

`PulseUI.RegisterIcon(name, image, rectOffset, rectSize)` adds your own icon.

```lua
{{install}}

-- a whole image
PulseUI.RegisterIcon("mine", "rbxassetid://123456")

-- one cell inside a sheet you uploaded
PulseUI.RegisterIcon("cell", "rbxassetid://123456", Vector2.new(4, 4), Vector2.new(64, 64))
```

Replace `123456` with your own asset id. Registered icons are checked before the built-in sheet, and they show up in `IconNames()`.

## How icons are loaded

1. On first run the library downloads `icons/sheet.png` from the base URL and caches it in the executor workspace as `PulseUI/icons_r1.png` with `writefile`.
2. It loads the cached file with `getcustomasset`. Later runs read the cache and make no network request.
3. The sheet has 64 px cells in 15 columns. The library looks icons up by name.

The cache file name contains the icon revision (`ICON_REV`). A new revision uses a new file name, so cached sheets refresh.

## Fallback behavior

If `HttpGet`, `writefile` or `getcustomasset` is missing, or the download fails, the window still works. A few icons (`x`, `minus`, `plus`, the chevrons, `check`, `info` and the alert icons) show a simple text glyph. How other icons look in this mode is not yet verified.

## Globals

Set these before loading the library.

| Global | Effect |
| --- | --- |
| `getgenv().PULSEUI_BASE` | Alternate host for `icons/sheet.png`. Must end with `/`. Useful for forks. |
| `getgenv().PULSEUI_ICON_ASSET` | An uploaded sheet such as `"rbxassetid://123"`. When set, nothing is downloaded. |

```lua
getgenv().PULSEUI_BASE = "https://raw.githubusercontent.com/<user>/<repo>/refs/heads/main/"
{{install}}
```
