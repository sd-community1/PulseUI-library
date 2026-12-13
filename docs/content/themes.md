---
title: Themes
group: Core
order: 4
slug: themes
description: The four presets, SetPreset, SetColor keys, a custom theme recipe and a live theme playground.
---
A theme is five base colors. PulseUI derives the rest.

## Presets

Set one with `Theme` in `CreateWindow` or later with `Win:SetPreset(name)`.

| Preset | Window | Card | Text | Dim | Accent |
| --- | --- | --- | --- | --- | --- |
| Obsidian | `0c0c0c` | `121212` | `f2f2f2` | `8a8a8a` | `ffffff` |
| Graphite | `1f1f1f` | `262626` | `f0f0f0` | `9b9b9b` | `ffffff` |
| Magenta | `1c1c1c` | `232323` | `f0f0f0` | `9b9b9b` | `c026d3` |
| Paper | `efefef` | `ffffff` | `111111` | `707070` | `111111` |

`PulseUI.PresetNames` lists the names. Unknown names fall back to Obsidian.

## SetColor

`Win:SetColor(key, color)` sets one base color, re-derives the others and updates the window. The base keys are `Window`, `Card`, `Text`, `Dim` and `Accent`.

:::note Derived keys
`Content`, `Control`, `Stroke`, `Off` and `On` are computed from the base colors every time `SetColor` runs. Setting one of them directly is overwritten by the next call, so change the base colors instead.
:::

## Derived colors

A theme is dark when the luminance of `Window` (`0.299 R + 0.587 G + 0.114 B`) is below `0.5`.

| Derived | Dark themes | Light themes |
| --- | --- | --- |
| `Content` | Window toward black, 40% | Window toward white, 60% |
| `Control` | Card toward white, 7% | Card toward black, 6% |
| `Stroke` | Card toward white, 13% | Card toward black, 14% |
| `Off` | Card toward white, 5% | Card toward black, 10% |
| `On` | Card toward white, 20% | Card toward black, 28% |

## Custom theme recipe

```lua
{{install}}

local Win = PulseUI.CreateWindow({ Title = "Custom theme", Folder = "CustomTheme", Theme = "Graphite" })

Win:SetColor("Window", Color3.fromHex("#14121f"))
Win:SetColor("Card", Color3.fromHex("#1b1830"))
Win:SetColor("Text", Color3.fromHex("#f4f2ff"))
Win:SetColor("Dim", Color3.fromHex("#9a96b8"))
Win:SetColor("Accent", Color3.fromHex("#6366f1"))

Win:AddTab("Main", "palette"):Section("Theme", "Left"):Paragraph("Five SetColor calls made this theme.")
```

## Theme playground

:::playground
:::
