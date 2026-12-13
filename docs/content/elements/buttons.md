---
title: Buttons
group: Elements
order: 5
slug: elements/buttons
description: One row of one or more buttons, each with an optional icon.
---
One row of one or more buttons, each with an optional icon.

:::preview buttons
:::

## Signature

```lua
Sec:Buttons(list)
Sec:Button(text, cb, icon, danger)
```

## Parameters

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `list` | `{ { text, cb, icon, danger } }` |  | Array of button definitions, used by `Buttons`. Buttons share the row width equally. |
| `text` | `string` |  | Button text (first item of each definition, or first argument of `Button`). |
| `cb` | `function` |  | Runs on click. |
| `icon` {badge:optional} | `string` | `nil` | Icon name. |
| `danger` {badge:optional} | `boolean` | `false` | Draws the button in the danger color. |

## Returns

Nothing.

## Example

```lua
local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()

local Win = PulseUI.CreateWindow({ Title = "Docs example", Icon = "sparkles", Folder = "DocsExample" })
local Tab = Win:AddTab("Main", "home")
local Sec = Tab:Section("General", "Left")

Sec:Buttons({
    { "Notify", function() Win:Notify("Hello", 4, "info", "Docs") end, "bell" },
    { "Warn", function() Win:Notify("Careful", 4, "warning", "Docs") end, "triangle-alert" },
})

Sec:Button("Delete", function() print("deleted") end, "trash", true)
```

## Notes

- `Button(...)` is a shortcut for a `Buttons` row with one entry.
- Definitions are positional tables: `{ text, callback, icon, danger }`.
- Buttons have no flag, because they hold no value.

## Related

[Info](#/elements/info), [Icons](#/icons)
