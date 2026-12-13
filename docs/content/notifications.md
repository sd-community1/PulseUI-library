---
title: Notifications
group: Core
order: 3
slug: notifications
description: Win:Notify kinds, duration, titles and stacking.
---
```lua
{{install}}

local Win = PulseUI.CreateWindow({ Title = "Notify demo", Folder = "NotifyDemo" })
local Sec = Win:AddTab("Main", "bell"):Section("Toasts", "Left")

Sec:Buttons({
    { "Info", function() Win:Notify("Saved your settings", 4, "info", "Settings") end, "check" },
    { "Warning", function() Win:Notify("Config file not found", 5, "warning", "Settings") end, "triangle-alert" },
})
```

## Signature

`Win:Notify(text, dur, kind, title)`

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | string | | Message text. |
| `dur` | number | `3` | Seconds before the toast closes. A progress bar counts down. |
| `kind` | string | `"info"` | `"info"` uses the theme accent. `"warning"` uses an orange color. |
| `title` | string | `nil` | Optional title line above the text. The toast is a little taller with a title. |

## Behavior

- Toasts appear in the **top-right** corner and stack.
- At most **6** toasts are shown. A seventh removes the oldest one.
- Clicking a toast closes it.
- `Notify` does nothing after the window is destroyed.
