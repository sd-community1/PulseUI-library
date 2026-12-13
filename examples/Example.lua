-- PulseUI example: every component in one window
local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()

local Win = PulseUI.CreateWindow({
    Title = "Example Hub", Icon = "sparkles", Theme = "Obsidian", Folder = "ExampleHub",
    ToggleKey = Enum.KeyCode.RightShift,
    OnClose = function() print("closed") end,
})

local Main = Win:AddTab("Main", "home")
local Controls = Main:Section("Controls", "Left")
Controls:Toggle("Enabled", true, function(v) print("enabled", v) end, "enabled")
Controls:Slider("Speed", 1, 100, 16, function(v) print("speed", v) end, { step = 1, suffix = " sps" }, "speed")
Controls:Dropdown("Mode", { "Easy", "Normal", "Hard" }, "Normal", function(v) print("mode", v) end, "mode")
Controls:MultiSelect("Targets", { "Players", "NPCs", "Items" }, { Players = true }, function(name, on) print(name, on) end, "targets")
Controls:Keybind("Action key", Enum.KeyCode.F, function(k) print("key", k) end, "key")
Controls:ColorPicker("Accent", Color3.fromRGB(192, 38, 211), function(c) Win:SetColor("Accent", c) end, "accent")

local Actions = Main:Section("Actions", "Right")
Actions:Info("Version", PulseUI.Version)
Actions:Paragraph("Buttons can carry any icon from the PulseUI sheet.")
Actions:TextBox("Name", "type here", function(t) print("text", t) end)
Actions:Buttons({
    { "Notify", function() Win:Notify("Hello from PulseUI", 4, "info", "Example") end, "bell" },
    { "Warn", function() Win:Notify("Careful!", 4, "warning", "Warning") end, "triangle-alert" },
})
Actions:Button("Delete", function() print("deleted") end, "trash", true)

local Settings = Win:AddTab("Settings", "settings", true)
local Cfg = Settings:Section("Config", "Left")
Cfg:Buttons({
    { "Save", function() Win:SaveConfig("default") end, "save" },
    { "Load", function() Win:LoadConfig("default") end, "folder-open" },
})
