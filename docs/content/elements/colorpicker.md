---
title: ColorPicker
group: Elements
order: 10
slug: elements/colorpicker
description: A color swatch that opens a picker popup.
---
A color swatch that opens a picker popup.

:::preview colorpicker
:::

## Signature

```lua
Sec:ColorPicker(text, default, cb, flag)
```

## Parameters

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `string` |  | Row label. |
| `default` | `Color3` |  | Initial color. |
| `cb` {badge:optional} | `function` | `nil` | `cb(color: Color3)`. Runs when the color changes. |
| `flag` {badge:optional} | `string` | `nil` | Config key. Flagged controls are saved and restored by `SaveConfig` and `LoadConfig`. |

## Returns

An object with `Set(c, silent)` and `Get()`. `Get` returns a hex string without `#`; `Set` accepts a `Color3` or a hex string.

## Example

```lua
local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()

local Win = PulseUI.CreateWindow({ Title = "Docs example", Icon = "sparkles", Folder = "DocsExample" })
local Tab = Win:AddTab("Main", "home")
local Sec = Tab:Section("General", "Left")

local Accent = Sec:ColorPicker("Accent", Color3.fromRGB(192, 38, 211), function(c)
    Win:SetColor("Accent", c)
end, "accent")

print(Accent.Get())   -- "c026d3"
Accent.Set("6366f1")
```

## Notes

- Pass a real `Color3` as `default`.
- The flag stores a hex string such as `"c026d3"`.
- See the Themes page to connect a picker to `SetColor`.

## Related

[Keybind](#/elements/keybind), [Themes](#/themes)
