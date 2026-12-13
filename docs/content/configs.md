---
title: Configs and flags
group: Core
order: 5
slug: configs
description: How flags work, SaveConfig, LoadConfig, ListConfigs, DeleteConfig and where files are stored.
---
A **flag** is a string you pass as the last argument of a control. Flagged controls are saved by `Win:SaveConfig(name)` and restored by `Win:LoadConfig(name)`.

```lua
{{install}}

local Win = PulseUI.CreateWindow({ Title = "Config demo", Folder = "ConfigDemo" })
local Sec = Win:AddTab("Main", "home"):Section("Settings", "Left")

Sec:Toggle("Enabled", true, nil, "enabled")
Sec:Slider("Speed", 1, 100, 16, nil, { step = 1 }, "speed")
Sec:Dropdown("Mode", { "Easy", "Normal", "Hard" }, "Normal", nil, "mode")
Sec:MultiSelect("Targets", { "Players", "NPCs" }, { Players = true }, nil, "targets")
Sec:Keybind("Action key", Enum.KeyCode.F, nil, "key")
Sec:ColorPicker("Accent", Color3.fromRGB(192, 38, 211), nil, "accent")

local Cfg = Win:AddTab("Settings", "settings", true):Section("Config", "Left")
Cfg:Buttons({
    { "Save", function()
        local ok, err = Win:SaveConfig("default")
        Win:Notify(ok and "Saved" or tostring(err), 3, ok and "info" or "warning")
    end, "save" },
    { "Load", function()
        local ok, err = Win:LoadConfig("default")
        Win:Notify(ok and "Loaded" or tostring(err), 3, ok and "info" or "warning")
    end, "folder-open" },
})
```

## What is saved

| Control | Stored value |
| --- | --- |
| Toggle | `true` or `false` |
| Slider | number |
| Dropdown | the selected value |
| MultiSelect | one entry per item, named `<flag>_<item>`, each `true` or `false` |
| Keybind | key name, for example `"F"` |
| ColorPicker | hex string without `#`, for example `"c026d3"` |

[TextBox](#/elements/textbox), [Info](#/elements/info), [Paragraph](#/elements/paragraph) and [Buttons](#/elements/buttons) have no flag.

## Where files live

Configs are JSON files at `<Folder>/<name>.json` inside the executor workspace, where `Folder` is the `CreateWindow` option (default `PulseUI`). Keys are flag names, values are the stored values.

## Functions

| Call | Returns |
| --- | --- |
| `Win:SaveConfig(name)` | `ok, err`. `false` with a message if file functions are missing or `name` is empty. |
| `Win:LoadConfig(name)` | `true`, or `false, message` if the file cannot be read. |
| `Win:ListConfigs()` | Sorted list of names. Empty if `listfiles` is missing or the folder does not exist. |
| `Win:DeleteConfig(name)` | `ok, err`. `false` with a message if `delfile` is missing. |

## Gotchas

- `LoadConfig` calls each control's `Set`, so **callbacks run** when a config loads. A Slider whose value does not change does not call its callback.
- Flags that are in the file but not in the window are ignored.
- Keep flag names unique inside a window. A second control with the same flag replaces the first one in the config.
- `SaveConfig` needs `writefile` and `readfile`. See [Executor compatibility](#/compatibility).
