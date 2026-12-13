---
title: Dropdown
group: Elements
order: 3
slug: elements/dropdown
description: A single-choice list that opens in a popup.
---
A single-choice list that opens in a popup.

:::preview dropdown
:::

## Signature

```lua
Sec:Dropdown(text, values, default, cb, flag)
```

## Parameters

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `string` |  | Row label. |
| `values` | `{ any }` |  | Choices, in display order. |
| `default` {badge:optional} | `any` | `values[1]` | Initially selected value. |
| `cb` {badge:optional} | `function` | `nil` | `cb(value)`. Runs when a choice is picked. |
| `flag` {badge:optional} | `string` | `nil` | Config key. Flagged controls are saved and restored by `SaveConfig` and `LoadConfig`. |

## Returns

An object with `Set(v, silent)`, `Get()` and `SetValues(list)`.

## Example

```lua
local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()

local Win = PulseUI.CreateWindow({ Title = "Docs example", Icon = "sparkles", Folder = "DocsExample" })
local Tab = Win:AddTab("Main", "home")
local Sec = Tab:Section("General", "Left")

local Mode = Sec:Dropdown("Mode", { "Easy", "Normal", "Hard" }, "Normal", function(v)
    print("mode", v)
end, "mode")

Mode.SetValues({ "Easy", "Normal", "Hard", "Insane" })
```

## Notes

- `Set` stores any value and does not check it against the list.
- `SetValues` replaces the list used by the popup. It does not change the current selection.
- The flag stores the selected value, so keep values JSON-friendly (strings or numbers).

## Related

[MultiSelect](#/elements/multiselect), [Buttons](#/elements/buttons)
