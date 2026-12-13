---
title: Keybind
group: Elements
order: 9
slug: elements/keybind
description: A button that records the next key the user presses.
---
A button that records the next key the user presses.

:::preview keybind
:::

## Signature

```lua
Sec:Keybind(text, default, cb, flag)
```

## Parameters

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `string` |  | Row label. |
| `default` {badge:optional} | `Enum.KeyCode` | `nil` | Initial key. The button shows `None` when missing. |
| `cb` {badge:optional} | `function` | `nil` | `cb(key: Enum.KeyCode)`. Runs when a new key is recorded. |
| `flag` {badge:optional} | `string` | `nil` | Config key. Flagged controls are saved and restored by `SaveConfig` and `LoadConfig`. |

## Returns

An object with `Set(name, silent)` and `Get()`. Both use the key **name** as a string.

## Example

```lua
local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()

local Win = PulseUI.CreateWindow({ Title = "Docs example", Icon = "sparkles", Folder = "DocsExample" })
local Tab = Win:AddTab("Main", "home")
local Sec = Tab:Section("General", "Left")

local Action = Sec:Keybind("Action key", Enum.KeyCode.F, function(key)
    print("new key", key.Name)
end, "actionkey")

print(Action.Get())       -- "F"
Action.Set("G", true)
```

## Notes

- Click the button, then press a key. Escape cancels and keeps the old key.
- The callback receives an `Enum.KeyCode`. `Get` and the flag use its name, for example `"F"`.
- `Set` ignores names that are not in `Enum.KeyCode`.
- The Keybind itself does not run your feature. Listen for the key with `UserInputService` and compare to the recorded key.

## Related

[Toggle](#/elements/toggle), [ColorPicker](#/elements/colorpicker)
