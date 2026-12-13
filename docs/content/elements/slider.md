---
title: Slider
group: Elements
order: 2
slug: elements/slider
description: A draggable number slider with a value label.
---
A draggable number slider with a value label.

:::preview slider
:::

## Signature

```lua
Sec:Slider(text, min, max, default, cb, o, flag)
```

## Parameters

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `string` |  | Row label. |
| `min` | `number` |  | Lowest value. |
| `max` | `number` |  | Highest value. |
| `default` {badge:optional} | `number` | `min` | Initial value. |
| `cb` {badge:optional} | `function` | `nil` | `cb(value: number)`. Runs when the value changes. |
| `o` {badge:optional} | `table` | `{}` | Options table: `step` (default `1`) and `suffix` (default empty string, appended to the label). |
| `flag` {badge:optional} | `string` | `nil` | Config key. Flagged controls are saved and restored by `SaveConfig` and `LoadConfig`. |

## Returns

An object with `Set(v, silent)` and `Get()`.

## Example

```lua
local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()

local Win = PulseUI.CreateWindow({ Title = "Docs example", Icon = "sparkles", Folder = "DocsExample" })
local Tab = Win:AddTab("Main", "home")
local Sec = Tab:Section("General", "Left")

local Speed = Sec:Slider("Speed", 1, 100, 16, function(v)
    print("speed", v)
end, { step = 1, suffix = " sps" }, "speed")

Speed.Set(50)
```

## Notes

- `Set` rounds to the nearest `step` and clamps to `min` and `max`.
- `Set` does nothing when the rounded value equals the current value, unless `silent` is passed.
- Because `o` comes before `flag`, pass `nil` or `{}` for `o` when you only need a flag.

## Related

[Toggle](#/elements/toggle), [Dropdown](#/elements/dropdown)
