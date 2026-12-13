---
title: Recipes
group: Guides
order: 1
slug: recipes
description: Six complete PulseUI scripts you can paste and run.
---
Each recipe is a full script.

## Settings window

```lua
{{install}}

local Win = PulseUI.CreateWindow({ Title = "Settings", Icon = "settings", Folder = "SettingsRecipe" })
local Tab = Win:AddTab("General", "sliders")
local Sec = Tab:Section("Display", "Left")

Sec:Toggle("Show hints", true, function(v) print("hints", v) end, "hints")
Sec:Slider("Volume", 0, 100, 60, function(v) print("volume", v) end, { step = 5, suffix = "%" }, "volume")
Sec:Dropdown("Language", { "English", "Arabic", "French" }, "English", function(v) print(v) end, "lang")

local Cfg = Win:AddTab("Config", "save", true):Section("Config", "Left")
Cfg:Buttons({
    { "Save", function() Win:SaveConfig("default") end, "save" },
    { "Load", function() Win:LoadConfig("default") end, "folder-open" },
})
```

## Filter list with MultiSelect

```lua
{{install}}

local Win = PulseUI.CreateWindow({ Title = "Log filter", Icon = "filter", Folder = "FilterRecipe" })
local Sec = Win:AddTab("Logs", "list"):Section("Levels", "Left")
local Count = Sec:Info("Visible levels", "3/4")

local shown = { Info = true, Warning = true, Error = true, Debug = false }
local levels = { "Info", "Warning", "Error", "Debug" }

Sec:MultiSelect("Levels", levels, shown, function(name, on)
    shown[name] = on
    local n = 0
    for _, l in ipairs(levels) do if shown[l] then n = n + 1 end end
    Count.Set(n .. "/" .. #levels)
end, "levels")
```

## Keybind-driven action

```lua
{{install}}

local UIS = game:GetService("UserInputService")
local Win = PulseUI.CreateWindow({ Title = "Keybind demo", Icon = "key", Folder = "KeybindRecipe" })
local Sec = Win:AddTab("Main", "home"):Section("Shortcut", "Left")

local current = Enum.KeyCode.F
Sec:Keybind("Say hello", current, function(key) current = key end, "hellokey")

UIS.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == current then
        Win:Notify("Hello from " .. current.Name, 3, "info", "Shortcut")
    end
end)
```

## Config manager tab

```lua
{{install}}

local Win = PulseUI.CreateWindow({ Title = "Config manager", Icon = "save", Folder = "ConfigRecipe" })
local Main = Win:AddTab("Main", "home"):Section("Settings", "Left")
Main:Toggle("Enabled", true, nil, "enabled")
Main:Slider("Speed", 1, 100, 16, nil, nil, "speed")

local Sec = Win:AddTab("Configs", "folder", true):Section("Manager", "Left")
local name = "default"
local Pick = Sec:Dropdown("Saved", Win:ListConfigs(), "default", function(v) name = v end)
Sec:TextBox("New name", "config name", function(t) if t ~= "" then name = t end end)
Sec:Buttons({
    { "Save", function()
        local ok, err = Win:SaveConfig(name)
        Win:Notify(ok and ("Saved " .. name) or tostring(err), 3, ok and "info" or "warning")
        Pick.SetValues(Win:ListConfigs())
    end, "save" },
    { "Load", function() Win:LoadConfig(name) end, "folder-open" },
    { "Delete", function() Win:DeleteConfig(name); Pick.SetValues(Win:ListConfigs()) end, "trash", true },
})
```

## Custom theme with color pickers

```lua
{{install}}

local Win = PulseUI.CreateWindow({ Title = "Theme editor", Icon = "palette", Folder = "ThemeRecipe", Theme = "Graphite" })
local Sec = Win:AddTab("Theme", "palette"):Section("Colors", "Left")

Sec:Dropdown("Preset", PulseUI.PresetNames, "Graphite", function(v) Win:SetPreset(v) end)
Sec:ColorPicker("Window", Color3.fromHex("#1f1f1f"), function(c) Win:SetColor("Window", c) end, "c_window")
Sec:ColorPicker("Card", Color3.fromHex("#262626"), function(c) Win:SetColor("Card", c) end, "c_card")
Sec:ColorPicker("Accent", Color3.fromHex("#ffffff"), function(c) Win:SetColor("Accent", c) end, "c_accent")
```

## Custom icon

```lua
{{install}}

-- Replace 123456 with the asset id of your own image.
PulseUI.RegisterIcon("mine", "rbxassetid://123456")

local Win = PulseUI.CreateWindow({ Title = "Custom icon", Icon = "mine", Folder = "IconRecipe" })
local Tab = Win:AddTab("Main", "mine")
Tab:Section("About", "Left"):Info("Has icon", tostring(PulseUI.HasIcon("mine")))
```
