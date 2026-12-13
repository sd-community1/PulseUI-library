---
title: Tabs and sections
group: Core
order: 2
slug: tabs
description: AddTab, bottom tabs, Section columns and layout tips.
---
A window has tabs. A tab has two columns. A column holds sections. A section holds controls.

```lua
{{install}}

local Win = PulseUI.CreateWindow({ Title = "Layout demo", Folder = "LayoutDemo" })

local Main = Win:AddTab("Main", "home")
local Left = Main:Section("Controls", "Left")
local Right = Main:Section("Status", "Right")

Left:Toggle("Enabled", true)
Right:Info("Version", PulseUI.Version)

local Settings = Win:AddTab("Settings", "settings", true)   -- pinned to the bottom
Settings:Section("Config", "Left"):Paragraph("Config buttons go here.")
```

## AddTab

`Win:AddTab(name, iconName, bottom)` adds a button to the sidebar and returns the tab. `bottom = true` pins the tab to the bottom group, which suits a Settings tab. Tabs keep the order you create them in.

## Section

`Tab:Section(title, side)` returns a section. `side` is `"Left"` or `"Right"`. Anything else uses the left column. The title is shown in capitals.

Create controls in the order you want to see them. Sections grow to fit their rows.

## Layout tips

- Put the controls people change often on the left and status or help text on the right.
- Keep sections short. Group related controls instead of making one long card.
- Use [Paragraph](#/elements/paragraph) for help text and [Info](#/elements/info) for values.
- Pick tab icons that people can tell apart at a glance. Browse the [icon gallery](#/icons).
