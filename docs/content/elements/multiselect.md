---
title: MultiSelect
group: Elements
order: 4
slug: elements/multiselect
description: A collapsible list of toggles with All and None buttons.
---
A collapsible list of toggles with All and None buttons.

:::preview multiselect
:::

## Signature

```lua
Sec:MultiSelect(text, items, state, cb, flag)
```

## Parameters

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `string` |  | Header label. The header shows `on/total`. |
| `items` | `{ string }` |  | Item names, in display order. |
| `state` {badge:optional} | `table` | `{}` | Map of item name to boolean. An item is on unless its value is `false`. |
| `cb` {badge:optional} | `function` | `nil` | `cb(name: string, on: boolean)`. Runs per item change. |
| `flag` {badge:optional} | `string` | `nil` | Flag prefix. Each item is saved as `<flag>_<item name>`. |

## Returns

Nothing. Items are plain toggles created inside the section.

## Example

```lua
local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()

local Win = PulseUI.CreateWindow({ Title = "Docs example", Icon = "sparkles", Folder = "DocsExample" })
local Tab = Win:AddTab("Main", "home")
local Sec = Tab:Section("General", "Left")

Sec:MultiSelect("Targets", { "Players", "NPCs", "Items" }, { Players = true, NPCs = false }, function(name, on)
    print(name, on)
end, "targets")
```

## Notes

- An item missing from `state` is on. Pass `false` to start it off.
- Each item is registered as its own flag: `targets_Players`, `targets_NPCs`, and so on. Do not reuse that pattern for another flag name.
- All and None call the callback once for every item.
- `state` is updated in place as the user changes items.

## Related

[Dropdown](#/elements/dropdown), [Toggle](#/elements/toggle)
