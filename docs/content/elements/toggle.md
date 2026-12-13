---
title: Toggle
group: Elements
order: 1
slug: elements/toggle
description: An on/off switch.
---
An on/off switch.

:::preview toggle
:::

## Signature

```lua
Sec:Toggle(text, default, cb, flag)
```

## Parameters

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `string` |  | Row label. |
| `default` {badge:optional} | `boolean` | `false` | Initial state. Any truthy value counts as on. |
| `cb` {badge:optional} | `function` | `nil` | `cb(state: boolean)`. Runs on each change. |
| `flag` {badge:optional} | `string` | `nil` | Config key. Flagged controls are saved and restored by `SaveConfig` and `LoadConfig`. |

## Returns

An object with `Set(v, silent)` and `Get()`.

## Example

```lua
local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()

local Win = PulseUI.CreateWindow({ Title = "Docs example", Icon = "sparkles", Folder = "DocsExample" })
local Tab = Win:AddTab("Main", "home")
local Sec = Tab:Section("General", "Left")

local Auto = Sec:Toggle("Auto save", true, function(v)
    print("auto save", v)
end, "autosave")

print(Auto.Get())      -- true
Auto.Set(false, true)  -- change without calling the callback
```

## Notes

- The callback is not called when the toggle is created.
- `Set(v, silent)` calls the callback unless `silent` is truthy.
- The flag stores a boolean.

## Related

[Slider](#/elements/slider), [Configs and flags](#/configs)
