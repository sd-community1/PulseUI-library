---
title: Paragraph
group: Elements
order: 7
slug: elements/paragraph
description: A block of wrapped, dimmed text.
---
A block of wrapped, dimmed text.

:::preview paragraph
:::

## Signature

```lua
Sec:Paragraph(text)
```

## Parameters

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `string` |  | Text to show. It wraps and the row grows to fit. |

## Returns

Nothing.

## Example

```lua
local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()

local Win = PulseUI.CreateWindow({ Title = "Docs example", Icon = "sparkles", Folder = "DocsExample" })
local Tab = Win:AddTab("Main", "home")
local Sec = Tab:Section("General", "Left")

Sec:Paragraph("Use this for short help text. It wraps onto several lines when needed.")
```

## Notes

- The text cannot be changed after creation. Use `Info` when you need to update a value.

## Related

[Info](#/elements/info), [TextBox](#/elements/textbox)
