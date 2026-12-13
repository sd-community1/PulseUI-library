---
title: Window
group: Core
order: 1
slug: window
description: CreateWindow options, toggle key, closing, destroying and multiple windows.
---
`PulseUI.CreateWindow(opts)` returns the window object that all other calls hang from.

```lua
{{install}}

local Win = PulseUI.CreateWindow({
    Title = "Example Hub",
    Icon = "sparkles",
    Theme = "Obsidian",
    Folder = "ExampleHub",
    ToggleKey = Enum.KeyCode.RightShift,
    OnClose = function() print("closed") end,
    CloseBody = "Close Example Hub?",
})
```

## Options

:::options
:::

All options are optional. Pass no table at all for defaults.

## Window methods

| Method | What it does |
| --- | --- |
| `Win:AddTab(name, icon, bottom?)` | Adds a tab. See [Tabs and sections](#/tabs). |
| `Win:Notify(text, seconds, kind, title?)` | Shows a toast. See [Notifications](#/notifications). |
| `Win:SetPreset(name)`, `Win:SetColor(key, c)` | Change the theme. See [Themes](#/themes). |
| `Win:SaveConfig(name)`, `Win:LoadConfig(name)`, `Win:ListConfigs()`, `Win:DeleteConfig(name)` | Config files. See [Configs and flags](#/configs). |
| `Win:SetScale(v)` | Multiplies the automatic window scale. |
| `Win:SetMinimized(v)` | Collapses the window to a header pill. |
| `Win:SetVisible(v)`, `Win:Toggle()` | Show or hide the window. |
| `Win:RequestClose()` | Opens the confirmation dialog. |
| `Win:Close()` | Animates out, calls `OnClose`, then destroys. |
| `Win:Destroy()` | Removes the interface immediately. |

The full list with parameters is in the [API reference](#/api).

## Toggle key

`ToggleKey` shows and hides the window. You can change it later by assigning `Win.ToggleKey = Enum.KeyCode.F4`. Pair it with a [Keybind](#/elements/keybind) to let users choose.

:::tip Touch devices
A key cannot be pressed on a touch screen. Give touch users another way to reopen the window, for example your own button that calls `Win:SetVisible(true)`. Behavior on specific devices is not yet verified.
:::

## Closing and OnClose

The close button on the window opens a confirmation dialog. When the user confirms, `Win:Close()` runs, then `OnClose` is called inside `pcall`, then the window is destroyed. Use `OnClose` to stop your own loops and connections.

`Win:Destroy()` removes the interface without the animation and **without** calling `OnClose`.

```lua
local Win = PulseUI.CreateWindow({
    Title = "Cleanup demo",
    OnClose = function()
        print("stop my loops here")
    end,
})
```

## Fields

:::fields Window
:::

## Multiple windows

Each `CreateWindow` call makes its own `ScreenGui`, named `<Folder>UI`. Give each window a different `Folder` so configs do not mix.

```lua
local A = PulseUI.CreateWindow({ Title = "Tools", Folder = "ToolsHub" })
local B = PulseUI.CreateWindow({ Title = "Cosmetics", Folder = "CosmeticsHub", Theme = "Magenta" })
```
