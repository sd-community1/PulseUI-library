---
title: Info
group: Elements
order: 6
slug: elements/info
description: A read-only label and value row.
---
A read-only label and value row.

:::preview info
:::

## Signature

```lua
Sec:Info(text, value)
```

## Parameters

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `string` |  | Left label. |
| `value` {badge:optional} | `any` | `""` | Right value. Converted with `tostring`. |

## Returns

An object with `Set(value)`.

## Example

```lua
local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()

local Win = PulseUI.CreateWindow({ Title = "Docs example", Icon = "sparkles", Folder = "DocsExample" })
local Tab = Win:AddTab("Main", "home")
local Sec = Tab:Section("General", "Left")

local Version = Sec:Info("Version", PulseUI.Version)
Version.Set("1.0.1")
```

## Notes

- Info has no `Get` and no flag.
- Long values are cut off with an ellipsis.

## Related

[Paragraph](#/elements/paragraph), [Buttons](#/elements/buttons)
