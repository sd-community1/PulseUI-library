---
title: Quick start
group: Start
order: 2
slug: quick-start
description: Install PulseUI and create your first window with a tab, a toggle, a slider and a notification.
---
## Requirements

- A Roblox script executor that supports `loadstring` and `game:HttpGet`.
- For icons and config files, also `writefile`, `readfile`, `getcustomasset` and `isfile`. See [Executor compatibility](#/compatibility).

## Install

```lua
{{install}}
```

`PulseUI` is the library table. `PulseUI.Version` is `{{version}}` in this release.

## Your first window

```lua
{{install}}

local Win = PulseUI.CreateWindow({
    Title = "My Script",
    Icon = "sparkles",
    Theme = "Obsidian",
    Folder = "MyScript",
})

local Tab = Win:AddTab("Main", "home")
local Sec = Tab:Section("General", "Left")

Sec:Toggle("Enabled", true, function(v) print("enabled", v) end, "enabled")
Sec:Slider("Speed", 1, 100, 16, function(v) print("speed", v) end, { step = 1, suffix = " sps" }, "speed")
Sec:Button("Say hi", function()
    Win:Notify("Hello!", 4, "info", "My Script")
end, "bell")
```

## What you should see

- A window titled **My Script** in the middle of the screen, with a **Main** tab in the sidebar.
- A card titled **GENERAL** holding a switch, a slider with the label `16 sps`, and a button.
- Pressing **Say hi** shows a toast in the top-right corner with a progress bar.

:::tip Names used on this site
Examples always use `Win` for the window, `Tab` for a tab and `Sec` for a section.
:::

## Next steps

- [Window](#/window) for every `CreateWindow` option.
- [Tabs and sections](#/tabs) for layout.
- [Configs and flags](#/configs) to save settings.
