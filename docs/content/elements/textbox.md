---
title: TextBox
group: Elements
order: 8
slug: elements/textbox
description: A single-line text input.
---
A single-line text input.

:::preview textbox
:::

## Signature

```lua
Sec:TextBox(text, placeholder, cb)
```

## Parameters

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `string` |  | Row label. |
| `placeholder` {badge:optional} | `string` | `"..."` | Placeholder text. |
| `cb` {badge:optional} | `function` | `nil` | `cb(text: string)`. Runs when the box loses focus. |

## Returns

An object with `Get()` and `Set(v)`.

## Example

```lua
local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()

local Win = PulseUI.CreateWindow({ Title = "Docs example", Icon = "sparkles", Folder = "DocsExample" })
local Tab = Win:AddTab("Main", "home")
local Sec = Tab:Section("General", "Left")

local Name = Sec:TextBox("Name", "type here", function(text)
    print("name is", text)
end)

print(Name.Get())
```

## Notes

- TextBox has no `flag` parameter, so its text is not saved in configs.
- The callback runs on focus lost, not on every keystroke.
- `Set` changes the text without calling the callback.

## Related

[Keybind](#/elements/keybind), [Paragraph](#/elements/paragraph)
