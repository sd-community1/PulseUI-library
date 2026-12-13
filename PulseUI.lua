--[[
  PulseUI  v1.0.0   -   Roblox UI library for script hubs
  License: see the LICENSE file in the repository (set by the author)

  local PulseUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/PulseUI.lua"))()
  local Win = PulseUI.CreateWindow({ Title = "My Script", Icon = "sparkles", Theme = "Obsidian", Folder = "MyScript" })
  local Tab = Win:AddTab("Main", "home")
  local Sec = Tab:Section("General", "Left")
  Sec:Toggle("Enabled", true, function(v) end, "enabled_flag")

  See README.md for the full API and the icon list (142 icons).
]]
local Players     = game:GetService("Players")
local Workspace   = game:GetService("Workspace")
local CoreGui     = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

local PulseUI = {}

do
    local TweenService = game:GetService("TweenService")
    local UIS          = game:GetService("UserInputService")
    local HttpService  = game:GetService("HttpService")
    local Workspace_   = game:GetService("Workspace")
    local CoreGui_     = game:GetService("CoreGui")
    local Players_     = game:GetService("Players")

    local function hex(s) return Color3.fromHex("#" .. s) end
    local function toHex(c)
        return string.format("%02x%02x%02x",
            math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
    end
    local WHITE, BLACK = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
    local DANGER = Color3.fromRGB(236, 80, 80)
    local FONT, FONT_B = Enum.Font.GothamMedium, Enum.Font.GothamBold
    local LEFT, RIGHT = Enum.TextXAlignment.Left, Enum.TextXAlignment.Right

    local function tween(inst, props, t, style, dir)
        local ok, tw = pcall(function()
            return TweenService:Create(inst, TweenInfo.new(t or 0.22, style or Enum.EasingStyle.Quint,
                dir or Enum.EasingDirection.Out), props)
        end)
        if ok and tw then
            tw:Play()
            return tw
        end
        for k, v in pairs(props) do pcall(function() inst[k] = v end) end
    end

    -- ───── Icons ─────
    -- The icon sheet (icons/sheet.png, 64px cells) is downloaded once from BaseUrl and cached with writefile.
    -- Override the host with:   getgenv().PULSEUI_BASE = "https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/"
    -- Or use an uploaded sheet: getgenv().PULSEUI_ICON_ASSET = "rbxassetid://123"
    -- If nothing works the UI still runs and shows simple text glyphs instead of icons.
    PulseUI.Version = "1.0.0"
    PulseUI.BaseUrl = "https://raw.githubusercontent.com/sd-community1/PulseUI-library/refs/heads/main/"
    local ICON_REV = 1
    local ICON_CELL = 64
    local ICON_POS = {
        ["activity"] = Vector2.new(4, 4),
        ["archive"] = Vector2.new(72, 4),
        ["arrow-down"] = Vector2.new(140, 4),
        ["arrow-left"] = Vector2.new(208, 4),
        ["arrow-right"] = Vector2.new(276, 4),
        ["arrow-up"] = Vector2.new(344, 4),
        ["bar-chart"] = Vector2.new(412, 4),
        ["battery"] = Vector2.new(480, 4),
        ["bell"] = Vector2.new(548, 4),
        ["bell-ring"] = Vector2.new(616, 4),
        ["bomb"] = Vector2.new(684, 4),
        ["bookmark"] = Vector2.new(752, 4),
        ["box"] = Vector2.new(820, 4),
        ["bug"] = Vector2.new(888, 4),
        ["calendar"] = Vector2.new(956, 4),
        ["camera"] = Vector2.new(4, 72),
        ["check"] = Vector2.new(72, 72),
        ["chevron-down"] = Vector2.new(140, 72),
        ["chevron-left"] = Vector2.new(208, 72),
        ["chevron-right"] = Vector2.new(276, 72),
        ["chevron-up"] = Vector2.new(344, 72),
        ["chevrons-up-down"] = Vector2.new(412, 72),
        ["circle-alert"] = Vector2.new(480, 72),
        ["circle-check"] = Vector2.new(548, 72),
        ["circle-help"] = Vector2.new(616, 72),
        ["circle-x"] = Vector2.new(684, 72),
        ["clipboard"] = Vector2.new(752, 72),
        ["clock"] = Vector2.new(820, 72),
        ["cloud"] = Vector2.new(888, 72),
        ["code"] = Vector2.new(956, 72),
        ["coins"] = Vector2.new(4, 140),
        ["compass"] = Vector2.new(72, 140),
        ["copy"] = Vector2.new(140, 140),
        ["cpu"] = Vector2.new(208, 140),
        ["crosshair"] = Vector2.new(276, 140),
        ["crown"] = Vector2.new(344, 140),
        ["crucifix"] = Vector2.new(412, 140),
        ["database"] = Vector2.new(480, 140),
        ["dice"] = Vector2.new(548, 140),
        ["doors-logo"] = Vector2.new(616, 140),
        ["doors-logo-16"] = Vector2.new(684, 140),
        ["download"] = Vector2.new(752, 140),
        ["eraser"] = Vector2.new(820, 140),
        ["external-link"] = Vector2.new(888, 140),
        ["eye"] = Vector2.new(956, 140),
        ["eye-off"] = Vector2.new(4, 208),
        ["file"] = Vector2.new(72, 208),
        ["file-code"] = Vector2.new(140, 208),
        ["file-text"] = Vector2.new(208, 208),
        ["filter"] = Vector2.new(276, 208),
        ["flag"] = Vector2.new(344, 208),
        ["flame"] = Vector2.new(412, 208),
        ["flask"] = Vector2.new(480, 208),
        ["folder"] = Vector2.new(548, 208),
        ["folder-open"] = Vector2.new(616, 208),
        ["gamepad"] = Vector2.new(684, 208),
        ["gauge"] = Vector2.new(752, 208),
        ["gem"] = Vector2.new(820, 208),
        ["ghost"] = Vector2.new(888, 208),
        ["globe"] = Vector2.new(956, 208),
        ["globe-16"] = Vector2.new(4, 276),
        ["grid"] = Vector2.new(72, 276),
        ["headphones"] = Vector2.new(140, 276),
        ["heart"] = Vector2.new(208, 276),
        ["home"] = Vector2.new(276, 276),
        ["hourglass"] = Vector2.new(344, 276),
        ["image"] = Vector2.new(412, 276),
        ["info"] = Vector2.new(480, 276),
        ["key"] = Vector2.new(548, 276),
        ["layers"] = Vector2.new(616, 276),
        ["layout-dashboard"] = Vector2.new(684, 276),
        ["link"] = Vector2.new(752, 276),
        ["list"] = Vector2.new(820, 276),
        ["loader"] = Vector2.new(888, 276),
        ["lock"] = Vector2.new(956, 276),
        ["log-out"] = Vector2.new(4, 344),
        ["mail"] = Vector2.new(72, 344),
        ["map-pin"] = Vector2.new(140, 344),
        ["maximize"] = Vector2.new(208, 344),
        ["maximize-2"] = Vector2.new(276, 344),
        ["menu"] = Vector2.new(344, 344),
        ["message-circle"] = Vector2.new(412, 344),
        ["mic"] = Vector2.new(480, 344),
        ["minimize"] = Vector2.new(548, 344),
        ["minus"] = Vector2.new(616, 344),
        ["minus-circle"] = Vector2.new(684, 344),
        ["moon"] = Vector2.new(752, 344),
        ["more-horizontal"] = Vector2.new(820, 344),
        ["more-vertical"] = Vector2.new(888, 344),
        ["move"] = Vector2.new(956, 344),
        ["music"] = Vector2.new(4, 412),
        ["paintbrush"] = Vector2.new(72, 412),
        ["palette"] = Vector2.new(140, 412),
        ["pause"] = Vector2.new(208, 412),
        ["pencil"] = Vector2.new(276, 412),
        ["pie-chart"] = Vector2.new(344, 412),
        ["play"] = Vector2.new(412, 412),
        ["plus"] = Vector2.new(480, 412),
        ["plus-circle"] = Vector2.new(548, 412),
        ["power"] = Vector2.new(616, 412),
        ["redo"] = Vector2.new(684, 412),
        ["refresh-cw"] = Vector2.new(752, 412),
        ["rocket"] = Vector2.new(820, 412),
        ["save"] = Vector2.new(888, 412),
        ["scan-eye"] = Vector2.new(956, 412),
        ["search"] = Vector2.new(4, 480),
        ["send"] = Vector2.new(72, 480),
        ["settings"] = Vector2.new(140, 480),
        ["share"] = Vector2.new(208, 480),
        ["shield"] = Vector2.new(276, 480),
        ["shield-check"] = Vector2.new(344, 480),
        ["siren"] = Vector2.new(412, 480),
        ["skull"] = Vector2.new(480, 480),
        ["sliders"] = Vector2.new(548, 480),
        ["smile"] = Vector2.new(616, 480),
        ["sparkles"] = Vector2.new(684, 480),
        ["star"] = Vector2.new(752, 480),
        ["stop"] = Vector2.new(820, 480),
        ["sun"] = Vector2.new(888, 480),
        ["sword"] = Vector2.new(956, 480),
        ["tag"] = Vector2.new(4, 548),
        ["target"] = Vector2.new(72, 548),
        ["terminal"] = Vector2.new(140, 548),
        ["timer"] = Vector2.new(208, 548),
        ["toggle-left"] = Vector2.new(276, 548),
        ["toggle-right"] = Vector2.new(344, 548),
        ["trash"] = Vector2.new(412, 548),
        ["triangle-alert"] = Vector2.new(480, 548),
        ["trophy"] = Vector2.new(548, 548),
        ["undo"] = Vector2.new(616, 548),
        ["unlock"] = Vector2.new(684, 548),
        ["upload"] = Vector2.new(752, 548),
        ["user"] = Vector2.new(820, 548),
        ["user-plus"] = Vector2.new(888, 548),
        ["users"] = Vector2.new(956, 548),
        ["video"] = Vector2.new(4, 616),
        ["volume"] = Vector2.new(72, 616),
        ["volume-x"] = Vector2.new(140, 616),
        ["wifi"] = Vector2.new(208, 616),
        ["wrench"] = Vector2.new(276, 616),
        ["x"] = Vector2.new(344, 616),
        ["zap"] = Vector2.new(412, 616)
    }
    local ICON_ALIAS = { ["door-open"] = "doors-logo", ["alert-triangle"] = "triangle-alert", ["close"] = "x",
        ["bell-ring"] = "bell-ring", ["gear"] = "settings", ["trash-2"] = "trash", ["alert-circle"] = "circle-alert",
        ["help-circle"] = "circle-help", ["check-circle"] = "circle-check", ["x-circle"] = "circle-x" }
    local customIcons = {}
    local SHEET_URL = nil
    do
        local env = (getgenv and getgenv()) or _G
        local asset = env.PULSEUI_ICON_ASSET
        if type(asset) == "string" and asset ~= "" then
            SHEET_URL = asset
        else
            pcall(function()
                local cache = "PulseUI/icons_r" .. ICON_REV .. ".png"
                pcall(function() if makefolder and not (isfolder and isfolder("PulseUI")) then makefolder("PulseUI") end end)
                local have = isfile and isfile(cache)
                if not have then
                    local base = env.PULSEUI_BASE or PulseUI.BaseUrl
                    local png = game:HttpGet(base .. "icons/sheet.png")
                    if type(png) ~= "string" or #png < 200 or string.sub(png, 2, 4) ~= "PNG" then return end
                    writefile(cache, png)
                end
                SHEET_URL = getcustomasset(cache)
            end)
        end
    end
    local FALLBACK = { x = "X", minus = "-", plus = "+", ["maximize-2"] = "+", ["chevron-down"] = "v", ["chevron-up"] = "^",
        ["chevron-left"] = "<", ["chevron-right"] = ">", check = "*", ["triangle-alert"] = "!", ["circle-alert"] = "!", info = "i" }

    function PulseUI.HasIcon(name) name = ICON_ALIAS[name] or name; return ICON_POS[name] ~= nil or customIcons[name] ~= nil end
    function PulseUI.IconNames()
        local out = {}
        for n in pairs(ICON_POS) do out[#out + 1] = n end
        for n in pairs(customIcons) do out[#out + 1] = n end
        table.sort(out); return out
    end
    -- Register your own icon: a full image ("rbxassetid://..."), or a cell inside a sheet (pass offset + size).
    function PulseUI.RegisterIcon(name, image, rectOffset, rectSize)
        customIcons[name] = { Url = image, ImageRectOffset = rectOffset or Vector2.new(0, 0), ImageRectSize = rectSize or Vector2.new(0, 0) }
    end
    local function iconData(name, size)
        name = ICON_ALIAS[name] or name
        if customIcons[name] then return customIcons[name] end
        if not SHEET_URL then return nil end
        if size and size <= 20 and ICON_POS[name .. "-16"] then name = name .. "-16" end
        local pos = ICON_POS[name]
        if not pos then return nil end
        return { Url = SHEET_URL, ImageRectSize = Vector2.new(ICON_CELL, ICON_CELL), ImageRectOffset = pos }
    end

    -- ثيمات جاهزة: 5 ألوان أساسية فقط، والباقي يُشتق
    local PRESETS = {
        Obsidian = { Window = "0c0c0c", Card = "121212", Text = "f2f2f2", Dim = "8a8a8a", Accent = "ffffff" },
        Graphite = { Window = "1f1f1f", Card = "262626", Text = "f0f0f0", Dim = "9b9b9b", Accent = "ffffff" },
        Magenta  = { Window = "1c1c1c", Card = "232323", Text = "f0f0f0", Dim = "9b9b9b", Accent = "c026d3" },
        Paper    = { Window = "efefef", Card = "ffffff", Text = "111111", Dim = "707070", Accent = "111111" },
    }
    PulseUI.PresetNames = { "Obsidian", "Graphite", "Magenta", "Paper" }

    local function lum(c) return 0.299 * c.R + 0.587 * c.G + 0.114 * c.B end

    local function derive(t)
        local dark = lum(t.Window) < 0.5
        if dark then
            t.Content = t.Window:Lerp(BLACK, 0.4)
            t.Control = t.Card:Lerp(WHITE, 0.07)
            t.Stroke  = t.Card:Lerp(WHITE, 0.13)
            t.Off     = t.Card:Lerp(WHITE, 0.05)
            t.On      = t.Card:Lerp(WHITE, 0.2)
        else
            t.Content = t.Window:Lerp(WHITE, 0.6)
            t.Control = t.Card:Lerp(BLACK, 0.06)
            t.Stroke  = t.Card:Lerp(BLACK, 0.14)
            t.Off     = t.Card:Lerp(BLACK, 0.1)
            t.On      = t.Card:Lerp(BLACK, 0.28)
        end
    end

    local function new(class, props, parent)
        local inst = Instance.new(class)
        if props then for k, v in pairs(props) do inst[k] = v end end
        if parent then inst.Parent = parent end
        return inst
    end
    local function corner(inst, r) return new("UICorner", { CornerRadius = UDim.new(0, r) }, inst) end

    local function tryParent(gui, target)
        if not target then return false end
        pcall(function() gui.Parent = target end)
        return gui.Parent == target
    end

    function PulseUI.CreateWindow(opts)
        opts = opts or {}
        local W = { Flags = {}, Tabs = {}, _conns = {}, _reg = {}, _refresh = {}, userScale = 1 }
        local theme = {}
        W.Theme = theme
        local destroyed = false

        local function setPreset(name)
            local p = PRESETS[name] or PRESETS.Obsidian
            for k, v in pairs(p) do theme[k] = hex(v) end
            derive(theme)
        end
        setPreset(opts.Theme or "Obsidian")

        local function bind(inst, prop, key)
            inst[prop] = theme[key]
            table.insert(W._reg, { inst, prop, key })
        end
        local function prune()
            local alive = {}
            for _, r in ipairs(W._reg) do
                if r[1].Parent then alive[#alive + 1] = r end
            end
            W._reg = alive
        end
        local function applyTheme()
            prune()
            for _, r in ipairs(W._reg) do r[1][r[2]] = theme[r[3]] end
            for _, fn in ipairs(W._refresh) do pcall(fn) end
        end
        local function stroke(inst, key, thick)
            local s = new("UIStroke", { Thickness = thick or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, inst)
            bind(s, "Color", key or "Stroke")
            return s
        end

        -- ───── الحاوية الرئيسية ─────
        local sg = new("ScreenGui", { Name = (opts.Folder or "PulseUI") .. "UI", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 100 })
        sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        local okH, hui = pcall(function() return gethui and gethui() end)
        if not (okH and hui and tryParent(sg, hui)) then
            if not tryParent(sg, CoreGui_) then sg.Parent = Players_.LocalPlayer:WaitForChild("PlayerGui") end
        end
        W.Gui = sg

        -- ───── الأبعاد المنطقية + التحجيم الآمن ─────
        local DW, DH = 760, 520
        local HEADER_H = 62
        local PILL_W = 290

        local function screenSize()
            local a = sg.AbsoluteSize
            if a.X < 100 or a.Y < 100 then
                local cam = Workspace_.CurrentCamera
                a = cam and cam.ViewportSize or Vector2.new(1280, 720)
            end
            return a
        end
        -- الحجم الفعلي = الحجم المناسب للشاشة × مقياس المستخدم، لكن لا يتجاوز الشاشة أبدًا
        local function targetScale()
            local a = screenSize()
            local base = math.clamp(math.min(a.Y * 0.8 / DH, a.X * 0.9 / DW), 0.4, 1.6)
            local maxFit = math.max(math.min((a.X - 16) / DW, (a.Y - 16) / DH), 0.35)
            return math.clamp(base * W.userScale, 0.35, maxFit)
        end
        local function clampCenter(w, h, x, y)
            local a = screenSize()
            local mx = math.max((a.X - w) / 2 - 6, 0)
            local my = math.max((a.Y - h) / 2 - 6, 0)
            return math.clamp(x, -mx, mx), math.clamp(y, -my, my)
        end

        -- outer = إطار بالبكسل الحقيقي (مثبّت من المنتصف)، main = المحتوى المنطقي مع UIScale
        local outer = new("Frame", { Name = "Outer", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(DW, DH), BackgroundTransparency = 1, BorderSizePixel = 0 }, sg)
        local main = new("Frame", { Name = "Main", Size = UDim2.fromOffset(DW, DH), BorderSizePixel = 0,
            ClipsDescendants = true, Active = true }, outer)
        bind(main, "BackgroundColor3", "Window")
        corner(main, 16); stroke(main, "Stroke")
        local uiscale = new("UIScale", { Scale = 1 }, main)
        W.Main = main

        local cx, cy = 0, 0                 -- إزاحة مركز النافذة عن مركز الشاشة
        local curW, curH, curS = DW, DH, 1  -- الحجم المنطقي والمقياس الحالي
        local pxW, pxH = DW, DH             -- الحجم الفعلي بالبكسل
        local toastScale = nil

        -- mode "center": يبقى المركز ثابتًا (تكبير/تصغير) | "topleft": تبقى الزاوية العلوية ثابتة (تصغير إلى شريط)
        local function apply(w, h, s, mode, dur)
            local nw, nh = w * s, h * s
            if toastScale then toastScale.Scale = math.clamp(s, 0.85, 1.3) end
            if mode == "topleft" then
                cx = cx + (nw - pxW) / 2
                cy = cy + (nh - pxH) / 2
            end
            cx, cy = clampCenter(nw, nh, cx, cy)
            curW, curH, curS, pxW, pxH = w, h, s, nw, nh
            local sizeU = UDim2.fromOffset(nw, nh)
            local posU = UDim2.new(0.5, cx, 0.5, cy)
            if not dur or dur <= 0 then
                outer.Size, outer.Position = sizeU, posU
                main.Size = UDim2.fromOffset(w, h)
                uiscale.Scale = s
            else
                tween(outer, { Size = sizeU, Position = posU }, dur)
                tween(main, { Size = UDim2.fromOffset(w, h) }, dur)
                tween(uiscale, { Scale = s }, dur)
            end
        end
        apply(DW, DH, targetScale(), "center", 0)

        function W:SetScale(v)
            W.userScale = v
            apply(curW, curH, targetScale(), "center", 0.2)
        end
        sg:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
            if not destroyed then apply(curW, curH, targetScale(), "center", 0.2) end
        end)

        -- ───── أيقونة PulseUI (مع بديل نصي) ─────
        local function makeIcon(parent, name, size)
            local box = new("Frame", { Size = UDim2.fromOffset(size, size), BackgroundTransparency = 1 }, parent)
            local img = new("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
                ScaleType = Enum.ScaleType.Fit, ImageColor3 = theme.Text }, box)
            local txt = new("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = FONT_B,
                TextSize = math.floor(size * 0.8), TextColor3 = theme.Text, Visible = false }, box)
            local ic = { Box = box, Img = img, Txt = txt }
            function ic.Set(n)
                local d = iconData(n, size)
                if d then
                    img.Image = d.Url
                    img.ImageRectSize = d.ImageRectSize
                    img.ImageRectOffset = d.ImageRectOffset
                    img.Visible, txt.Visible = true, false
                else
                    img.Visible, txt.Visible = false, true
                    txt.Text = FALLBACK[n] or string.upper(string.sub(n, 1, 1))
                end
            end
            function ic.SetColor(c, anim)
                if anim then
                    tween(img, { ImageColor3 = c }, 0.16)
                    tween(txt, { TextColor3 = c }, 0.16)
                else
                    img.ImageColor3, txt.TextColor3 = c, c
                end
            end
            ic.Set(name)
            return ic
        end

        -- ───── الهيدر ─────
        local header = new("Frame", { Name = "Header", Size = UDim2.new(1, 0, 0, HEADER_H), BackgroundTransparency = 1 }, main)
        local dragArea = new("Frame", { Size = UDim2.new(1, -112, 1, 0), BackgroundTransparency = 1, Active = true }, header)

        local logo = makeIcon(header, opts.Icon or "sparkles", 28)
        logo.Box.Position = UDim2.fromOffset(20, (HEADER_H - 28) / 2)
        logo.SetColor(theme.Accent)
        table.insert(W._refresh, function() logo.SetColor(theme.Accent) end)

        local titleBox = new("Frame", { Position = UDim2.fromOffset(62, 0), Size = UDim2.new(1, -176, 1, 0), BackgroundTransparency = 1 }, header)
        new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, titleBox)
        local titleLbl = new("TextLabel", { LayoutOrder = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 26),
            BackgroundTransparency = 1, Text = opts.Title or "PulseUI", Font = FONT_B, TextSize = 21, TextXAlignment = LEFT }, titleBox)
        bind(titleLbl, "TextColor3", "Text")
        local divider = new("Frame", { LayoutOrder = 2, Size = UDim2.fromOffset(2, 22), BorderSizePixel = 0 }, titleBox)
        bind(divider, "BackgroundColor3", "Stroke")
        local tabLbl = new("TextLabel", { LayoutOrder = 3, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 26),
            BackgroundTransparency = 1, Text = "", Font = FONT_B, TextSize = 19, TextXAlignment = LEFT }, titleBox)
        bind(tabLbl, "TextColor3", "Dim")

        local function headerButton(xOff, iconName, danger)
            local b = new("TextButton", { Size = UDim2.fromOffset(42, 42), AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, xOff, 0.5, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
                BorderSizePixel = 0 }, header)
            corner(b, 12)
            b.BackgroundColor3 = danger and DANGER or theme.Control
            if not danger then bind(b, "BackgroundColor3", "Control") end
            local ic = makeIcon(b, iconName, 22)
            ic.Box.AnchorPoint = Vector2.new(0.5, 0.5)
            ic.Box.Position = UDim2.fromScale(0.5, 0.5)
            ic.SetColor(theme.Dim)
            table.insert(W._refresh, function() ic.SetColor(theme.Dim) end)
            b.MouseEnter:Connect(function()
                tween(b, { BackgroundTransparency = 0 }, 0.12)
                ic.SetColor(danger and WHITE or theme.Text, true)
            end)
            b.MouseLeave:Connect(function()
                tween(b, { BackgroundTransparency = 1 }, 0.12)
                ic.SetColor(theme.Dim, true)
            end)
            return b, ic
        end
        local closeBtn = headerButton(-14, "x", true)
        local minBtn, minIcon = headerButton(-62, "minus", false)

        -- ───── الجسم: شريط جانبي + محتوى ─────
        local SIDE_W = 74
        local body = new("Frame", { Name = "Body", Position = UDim2.fromOffset(0, HEADER_H), Size = UDim2.new(1, 0, 1, -HEADER_H),
            BackgroundTransparency = 1 }, main)

        local sidebar = new("Frame", { Size = UDim2.new(0, SIDE_W, 1, 0), BackgroundTransparency = 1 }, body)
        local topList = new("Frame", { Position = UDim2.fromOffset(0, 8), Size = UDim2.new(1, 0, 1, -84), BackgroundTransparency = 1 }, sidebar)
        new("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Center }, topList)
        local bottomList = new("Frame", { AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, -14),
            Size = UDim2.new(1, 0, 0, 56), BackgroundTransparency = 1 }, sidebar)
        new("UIListLayout", { HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Bottom, Padding = UDim.new(0, 10) }, bottomList)

        local content = new("Frame", { Position = UDim2.fromOffset(SIDE_W, 0), Size = UDim2.new(1, -SIDE_W + 16, 1, 16), BorderSizePixel = 0 }, body)
        bind(content, "BackgroundColor3", "Content")
        corner(content, 16)
        local pagesHost = new("Frame", { Size = UDim2.new(1, -16, 1, -16), BackgroundTransparency = 1, ClipsDescendants = true }, content)

        -- ───── طبقة القوائم المنبثقة ─────
        local popLayer = new("Frame", { Name = "Popups", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 50 }, main)
        local blocker = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "",
            AutoButtonColor = false, ZIndex = 50, Visible = false }, popLayer)
        local currentPopup = nil

        local function closePopup()
            blocker.Visible = false
            if currentPopup then
                local f = currentPopup
                currentPopup = nil
                tween(f, { Size = UDim2.fromOffset(f.Size.X.Offset, 0) }, 0.14)
                task.delay(0.16, function()
                    if f.Parent then f:Destroy() end
                    prune()
                end)
            end
            if W._onPopupClose then
                local fn = W._onPopupClose
                W._onPopupClose = nil
                pcall(fn)
            end
        end
        blocker.MouseButton1Click:Connect(closePopup)

        local function openPopup(anchor, w, h, onClose, alignRight)
            closePopup()
            local rel = (anchor.AbsolutePosition - main.AbsolutePosition) / curS
            local ah, aw = anchor.AbsoluteSize.Y / curS, anchor.AbsoluteSize.X / curS
            local x = alignRight and (rel.X + aw - w) or rel.X
            x = math.clamp(x, 10, math.max(curW - w - 10, 10))
            local f = new("Frame", { Size = UDim2.fromOffset(w, 0), BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 51 }, popLayer)
            local y = rel.Y + ah + 6
            if y + h > curH - 8 then
                f.AnchorPoint = Vector2.new(0, 1)
                f.Position = UDim2.fromOffset(x, math.max(rel.Y - 6, h + 10))
            else
                f.Position = UDim2.fromOffset(x, y)
            end
            bind(f, "BackgroundColor3", "Card"); corner(f, 12); stroke(f, "Stroke")
            currentPopup = f
            blocker.Visible = true
            W._onPopupClose = onClose
            tween(f, { Size = UDim2.fromOffset(w, h) }, 0.2)
            return f
        end

        -- ───── تبويبات ─────
        local activeTab = nil
        local function recolorTabs(anim)
            for _, o in ipairs(W.Tabs) do
                o.icon.SetColor(o == activeTab and theme.Text or theme.Dim, anim)
            end
        end
        local function selectTab(t, instant)
            if activeTab == t then return end
            closePopup()
            activeTab = t
            for _, o in ipairs(W.Tabs) do
                local on = (o == t)
                if on then
                    o.page.Visible = true
                    if not instant then
                        o.page.Position = UDim2.fromOffset(0, 18)
                        tween(o.page, { Position = UDim2.fromOffset(0, 0) }, 0.32)
                    end
                else
                    o.page.Visible = false
                end
                tween(o.btn, { BackgroundTransparency = on and 0 or 1 }, 0.18)
                tween(o.ind, { Size = UDim2.fromOffset(4, on and 28 or 0), BackgroundTransparency = on and 0 or 1 }, 0.26)
            end
            recolorTabs(true)
            tabLbl.Text = t.name
        end
        table.insert(W._refresh, function() recolorTabs(false) end)

        function W:AddTab(name, iconName, bottom)
            local T = { name = name, sections = {}, cols = {} }
            local holder = bottom and bottomList or topList
            local btn = new("TextButton", { Size = UDim2.fromOffset(54, 54), Text = "", AutoButtonColor = false,
                BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = #W.Tabs + 1 }, holder)
            corner(btn, 15); bind(btn, "BackgroundColor3", "Content")
            local ic = makeIcon(btn, iconName, 26)
            ic.Box.AnchorPoint = Vector2.new(0.5, 0.5)
            ic.Box.Position = UDim2.fromScale(0.5, 0.5)
            ic.SetColor(theme.Dim)
            local ind = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, -8, 0.5, 0),
                Size = UDim2.fromOffset(4, 0), BackgroundTransparency = 1, BorderSizePixel = 0 }, btn)
            corner(ind, 2); bind(ind, "BackgroundColor3", "Accent")
            T.btn, T.icon, T.ind = btn, ic, ind

            btn.MouseEnter:Connect(function()
                if activeTab ~= T then tween(btn, { BackgroundTransparency = 0.5 }, 0.12) end
                if activeTab ~= T then ic.SetColor(theme.Text, true) end
            end)
            btn.MouseLeave:Connect(function()
                if activeTab ~= T then
                    tween(btn, { BackgroundTransparency = 1 }, 0.12)
                    ic.SetColor(theme.Dim, true)
                end
            end)

            local page = new("ScrollingFrame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
                ScrollBarThickness = 3, ScrollBarImageTransparency = 0.35, CanvasSize = UDim2.new(),
                AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false,
                ScrollingDirection = Enum.ScrollingDirection.Y }, pagesHost)
            bind(page, "ScrollBarImageColor3", "Dim")
            T.page = page
            new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Center }, page)
            new("Frame", { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1 }, page)
            local wrap = new("Frame", { LayoutOrder = 2, Size = UDim2.new(1, -44, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1 }, page)
            new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 22),
                SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Top }, wrap)
            new("Frame", { LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1 }, page)
            for i = 1, 2 do
                -- عمودان متساويان مع فراغ ثابت بينهما (22) فلا يمكن أن يتداخلا
                local col = new("Frame", { LayoutOrder = i, Size = UDim2.new(0.5, -11, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, wrap)
                new("UIListLayout", { Padding = UDim.new(0, 24), SortOrder = Enum.SortOrder.LayoutOrder }, col)
                T.cols[i] = col
            end

            btn.MouseButton1Click:Connect(function() selectTab(T) end)

            -- ───── قسم (عنوان + بطاقة) ─────
            function T:Section(title, side)
                local S = { rows = 0, tab = T }
                local col = T.cols[(side == "Right") and 2 or 1]
                local holderF = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1, LayoutOrder = #T.sections + 1 }, col)
                new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, holderF)
                local lbl = new("TextLabel", { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1,
                    Text = string.upper(title), Font = FONT_B, TextSize = 13, TextXAlignment = LEFT }, holderF)
                bind(lbl, "TextColor3", "Dim")
                new("UIPadding", { PaddingLeft = UDim.new(0, 8) }, lbl)
                local card = new("Frame", { LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BorderSizePixel = 0 }, holderF)
                bind(card, "BackgroundColor3", "Card"); corner(card, 13); stroke(card, "Stroke")
                new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, card)
                table.insert(T.sections, S)

                local function mkRow(height, auto)
                    S.rows = S.rows + 1
                    local row = new("Frame", { LayoutOrder = S.rows, Size = UDim2.new(1, 0, 0, height), BackgroundTransparency = 1 }, card)
                    S.lastRow = row
                    if auto then row.AutomaticSize = Enum.AutomaticSize.Y end
                    if S.rows > 1 then
                        local d = new("Frame", { Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -28, 0, 1), BorderSizePixel = 0 }, row)
                        bind(d, "BackgroundColor3", "Stroke")
                    end
                    return row
                end
                -- reserve = عرض بكسلات التحكم على اليمين (حتى لا يتداخل النص معه أبدًا)
                local function rowLabel(row, text, reserve)
                    local l = new("TextLabel", { Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -(16 + (reserve or 0) + 8), 1, 0),
                        BackgroundTransparency = 1, Text = text, Font = FONT, TextSize = 16,
                        TextXAlignment = LEFT, TextTruncate = Enum.TextTruncate.AtEnd }, row)
                    bind(l, "TextColor3", "Text")
                    return l
                end
                local function register(flag, get, set) if flag then W.Flags[flag] = { get = get, set = set } end end

                -- ── Toggle ──
                function S:Toggle(text, default, cb, flag)
                    local row = mkRow(52)
                    rowLabel(row, text, 66)
                    local track = new("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0),
                        Size = UDim2.fromOffset(50, 28), BorderSizePixel = 0 }, row)
                    corner(track, 14)
                    local knob = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(22, 22), BorderSizePixel = 0 }, track)
                    corner(knob, 11)
                    local state = default and true or false
                    local function render(anim)
                        local pos = UDim2.new(0, state and 25 or 3, 0.5, 0)
                        local tc = state and theme.Accent or theme.Stroke
                        local kc = state and ((lum(theme.Accent) < 0.5) and WHITE or theme.Window) or theme.Dim
                        if anim then
                            tween(track, { BackgroundColor3 = tc }, 0.22)
                            tween(knob, { Position = pos, BackgroundColor3 = kc }, 0.28, Enum.EasingStyle.Back)
                        else
                            track.BackgroundColor3, knob.Position, knob.BackgroundColor3 = tc, pos, kc
                        end
                    end
                    render(false)
                    table.insert(W._refresh, function() render(false) end)
                    local hit = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 2 }, row)
                    local obj = {}
                    function obj.Set(v, silent)
                        state = v and true or false
                        render(true)
                        if cb and not silent then cb(state) end
                    end
                    function obj.Get() return state end
                    hit.MouseButton1Click:Connect(function() obj.Set(not state) end)
                    register(flag, obj.Get, obj.Set)
                    return obj
                end

                -- ── Slider (سطر للنص والقيمة + سطر مستقل للشريط => لا تداخل) ──
                function S:Slider(text, min, max, default, cb, o, flag)
                    o = o or {}
                    local step = o.step or 1
                    local suffix = o.suffix or ""
                    local row = mkRow(70)
                    local lbl = rowLabel(row, text, 92)
                    lbl.Position = UDim2.fromOffset(16, 10)
                    lbl.Size = UDim2.new(1, -124, 0, 24)
                    local val = new("TextLabel", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 10),
                        Size = UDim2.fromOffset(100, 24), BackgroundTransparency = 1, Font = FONT_B, TextSize = 15,
                        TextXAlignment = RIGHT }, row)
                    bind(val, "TextColor3", "Dim")
                    local area = new("TextButton", { Position = UDim2.fromOffset(16, 38), Size = UDim2.new(1, -32, 0, 28),
                        BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, row)
                    local line = new("Frame", { Position = UDim2.new(0, 0, 0.5, -4), Size = UDim2.new(1, 0, 0, 8), BorderSizePixel = 0 }, area)
                    corner(line, 4); bind(line, "BackgroundColor3", "Control")
                    local fillF = new("Frame", { Size = UDim2.fromScale(0, 1), BorderSizePixel = 0 }, line)
                    corner(fillF, 4); bind(fillF, "BackgroundColor3", "Accent")
                    local knob = new("Frame", { Size = UDim2.fromOffset(22, 22), AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0, 0.5), BorderSizePixel = 0, ZIndex = 2 }, line)
                    corner(knob, 11); bind(knob, "BackgroundColor3", "Accent")
                    stroke(knob, "Card", 3)

                    local value = default or min
                    local function fmt(v)
                        if step < 1 then return string.format("%.2f", v) .. suffix end
                        return tostring(math.floor(v + 0.5)) .. suffix
                    end
                    local function render(anim)
                        local a = (value - min) / (max - min)
                        if anim then
                            tween(fillF, { Size = UDim2.fromScale(a, 1) }, 0.12, Enum.EasingStyle.Quad)
                            tween(knob, { Position = UDim2.fromScale(a, 0.5) }, 0.12, Enum.EasingStyle.Quad)
                        else
                            fillF.Size = UDim2.fromScale(a, 1)
                            knob.Position = UDim2.fromScale(a, 0.5)
                        end
                        val.Text = fmt(value)
                    end
                    render(false)
                    local obj = {}
                    function obj.Set(v, silent)
                        v = math.clamp(math.floor((v - min) / step + 0.5) * step + min, min, max)
                        if v == value and not silent then return end
                        value = v; render(true)
                        if cb and not silent then cb(value) end
                    end
                    function obj.Get() return value end
                    local dragging = false
                    local function setDrag(on)
                        dragging = on
                        pcall(function() T.page.ScrollingEnabled = not on end)
                        tween(knob, { Size = UDim2.fromOffset(on and 28 or 22, on and 28 or 22) }, 0.14, Enum.EasingStyle.Back)
                    end
                    local function fromInput(pos)
                        local rel = math.clamp((pos.X - area.AbsolutePosition.X) / math.max(area.AbsoluteSize.X, 1), 0, 1)
                        obj.Set(min + rel * (max - min))
                    end
                    area.InputBegan:Connect(function(input)
                        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                            setDrag(true); fromInput(input.Position)
                        end
                    end)
                    table.insert(W._conns, UIS.InputChanged:Connect(function(input)
                        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                            fromInput(input.Position)
                        end
                    end))
                    table.insert(W._conns, UIS.InputEnded:Connect(function(input)
                        if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                            setDrag(false)
                        end
                    end))
                    register(flag, obj.Get, obj.Set)
                    return obj
                end

                -- ── Dropdown ──
                function S:Dropdown(text, values, default, cb, flag)
                    local BW = 142
                    local row = mkRow(54)
                    rowLabel(row, text, BW)
                    local box = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0),
                        Size = UDim2.fromOffset(BW, 38), Text = "", AutoButtonColor = false, BorderSizePixel = 0 }, row)
                    corner(box, 10); bind(box, "BackgroundColor3", "Control"); stroke(box, "Stroke")
                    local cur = new("TextLabel", { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -40, 1, 0), BackgroundTransparency = 1,
                        Font = FONT, TextSize = 15, TextXAlignment = LEFT, TextTruncate = Enum.TextTruncate.AtEnd }, box)
                    bind(cur, "TextColor3", "Text")
                    local chev = makeIcon(box, "chevron-down", 18)
                    chev.Box.AnchorPoint = Vector2.new(0.5, 0.5)
                    chev.Box.Position = UDim2.new(1, -19, 0.5, 0)
                    chev.SetColor(theme.Dim)
                    table.insert(W._refresh, function() chev.SetColor(theme.Dim) end)
                    local value = default or values[1]
                    cur.Text = tostring(value)
                    local obj = {}
                    function obj.Set(v, silent)
                        value = v; cur.Text = tostring(v)
                        if cb and not silent then cb(v) end
                    end
                    function obj.Get() return value end
                    function obj.SetValues(list) values = list end
                    box.MouseEnter:Connect(function() tween(box, { BackgroundColor3 = theme.Stroke }, 0.12) end)
                    box.MouseLeave:Connect(function() tween(box, { BackgroundColor3 = theme.Control }, 0.12) end)
                    box.MouseButton1Click:Connect(function()
                        if currentPopup then closePopup(); return end
                        local itemH, maxItems = 40, 6
                        local h = math.min(#values, maxItems) * itemH + 12
                        local pop = openPopup(box, BW + 20, h, function() tween(chev.Box, { Rotation = 0 }, 0.2) end, true)
                        tween(chev.Box, { Rotation = 180 }, 0.2)
                        local list = new("ScrollingFrame", { Position = UDim2.fromOffset(6, 6), Size = UDim2.new(1, -12, 1, -12),
                            BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, CanvasSize = UDim2.new(),
                            AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 52 }, pop)
                        new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, list)
                        for i, v in ipairs(values) do
                            local selected = (v == value)
                            local it = new("TextButton", { LayoutOrder = i, Size = UDim2.new(1, 0, 0, itemH), AutoButtonColor = false,
                                Text = "", BorderSizePixel = 0, ZIndex = 52, BackgroundTransparency = selected and 0 or 1 }, list)
                            corner(it, 8); bind(it, "BackgroundColor3", "Control")
                            local tl = new("TextLabel", { Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -40, 1, 0), BackgroundTransparency = 1,
                                Text = tostring(v), Font = FONT, TextSize = 15, TextXAlignment = LEFT,
                                TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 53 }, it)
                            bind(tl, "TextColor3", "Text")
                            if selected then
                                local ck = makeIcon(it, "check", 18)
                                ck.Box.AnchorPoint = Vector2.new(1, 0.5)
                                ck.Box.Position = UDim2.new(1, -10, 0.5, 0)
                                ck.Box.ZIndex = 53
                                ck.SetColor(theme.Accent)
                            end
                            it.MouseEnter:Connect(function() if not selected then tween(it, { BackgroundTransparency = 0.5 }, 0.1) end end)
                            it.MouseLeave:Connect(function() if not selected then tween(it, { BackgroundTransparency = 1 }, 0.1) end end)
                            it.MouseButton1Click:Connect(function()
                                obj.Set(v); closePopup()
                            end)
                        end
                    end)
                    register(flag, obj.Get, obj.Set)
                    return obj
                end

                -- ── Button(s): عرض متساوٍ بدون أي تداخل ──
                -- list = { { "نص", callback, "اسم-أيقونة", danger } , ... }
                function S:Buttons(list)
                    local row = mkRow(62)
                    local n = #list
                    local gap = 10
                    local holderB = new("Frame", { Position = UDim2.fromOffset(12, 10), Size = UDim2.new(1, -24, 1, -20), BackgroundTransparency = 1 }, row)
                    new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, gap),
                        SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center }, holderB)
                    for i, b in ipairs(list) do
                        local danger = b[4]
                        local btn = new("TextButton", { LayoutOrder = i, Size = UDim2.new(1 / n, -gap * (n - 1) / n, 1, 0),
                            AutoButtonColor = false, Text = "", BorderSizePixel = 0 }, holderB)
                        corner(btn, 10)
                        local base = danger and DANGER or theme.Control
                        if danger then btn.BackgroundColor3 = DANGER else bind(btn, "BackgroundColor3", "Control") end
                        local inner = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, btn)
                        new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8),
                            HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder }, inner)
                        if b[3] then
                            local ic = makeIcon(inner, b[3], 20)
                            ic.Box.LayoutOrder = 1
                            ic.SetColor(danger and WHITE or theme.Text)
                            table.insert(W._refresh, function() ic.SetColor(danger and WHITE or theme.Text) end)
                        end
                        local tl = new("TextLabel", { LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 24),
                            BackgroundTransparency = 1, Text = b[1], Font = FONT_B, TextSize = 15, TextTruncate = Enum.TextTruncate.AtEnd }, inner)
                        if danger then tl.TextColor3 = WHITE else bind(tl, "TextColor3", "Text") end
                        btn.MouseEnter:Connect(function()
                            tween(btn, { BackgroundColor3 = danger and DANGER:Lerp(WHITE, 0.15) or theme.Stroke }, 0.12)
                        end)
                        btn.MouseLeave:Connect(function()
                            tween(btn, { BackgroundColor3 = danger and DANGER or theme.Control }, 0.14)
                        end)
                        btn.MouseButton1Down:Connect(function()
                            tween(btn, { BackgroundColor3 = danger and DANGER:Lerp(BLACK, 0.15) or theme.On }, 0.08)
                        end)
                        btn.MouseButton1Up:Connect(function()
                            tween(btn, { BackgroundColor3 = danger and DANGER or theme.Control }, 0.14)
                        end)
                        btn.MouseButton1Click:Connect(function() if b[2] then b[2]() end end)
                    end
                end
                function S:Button(text, cb, icon, danger) self:Buttons({ { text, cb, icon, danger } }) end

                -- ── MultiSelect: قائمة منسدلة بخيارات متعددة (كل خيار مفتاح مستقل) ──
                -- state[label] ~= false => مفعّل ؛ cb(label, value) عند كل تغيير
                function S:MultiSelect(text, items, state, cb, flag)
                    local header = mkRow(54)
                    rowLabel(header, text, 110)
                    local cnt = new("TextLabel", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -44, 0.5, 0),
                        Size = UDim2.fromOffset(64, 24), BackgroundTransparency = 1, Font = FONT_B, TextSize = 14,
                        TextXAlignment = RIGHT }, header)
                    bind(cnt, "TextColor3", "Dim")
                    local chev = makeIcon(header, "chevron-down", 18)
                    chev.Box.AnchorPoint = Vector2.new(1, 0.5)
                    chev.Box.Position = UDim2.new(1, -16, 0.5, 0)
                    chev.SetColor(theme.Dim)
                    table.insert(W._refresh, function() chev.SetColor(theme.Dim) end)
                    local hit = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 2 }, header)

                    local objs, kids, open = {}, {}, false
                    local function upd()
                        local n = 0
                        for _, l in ipairs(items) do if state[l] ~= false then n = n + 1 end end
                        cnt.Text = n .. "/" .. #items
                    end
                    self:Buttons({
                        { "All", function() for _, l in ipairs(items) do objs[l].Set(true) end end, "check" },
                        { "None", function() for _, l in ipairs(items) do objs[l].Set(false) end end, "x" },
                    })
                    kids[1] = S.lastRow
                    for _, l in ipairs(items) do
                        objs[l] = self:Toggle(l, state[l] ~= false, function(v)
                            state[l] = v; upd()
                            if cb then cb(l, v) end
                        end, flag and (flag .. "_" .. l) or nil)
                        kids[#kids + 1] = S.lastRow
                    end
                    for _, k in ipairs(kids) do k.Visible = false end
                    upd()
                    hit.MouseButton1Click:Connect(function()
                        open = not open
                        for _, k in ipairs(kids) do k.Visible = open end
                        tween(chev.Box, { Rotation = open and 180 or 0 }, 0.2)
                    end)
                end

                -- ── Info (نص + قيمة قابلة للتحديث) ──
                function S:Info(text, value)
                    local row = mkRow(48)
                    local l = rowLabel(row, text, 0)
                    l.Size = UDim2.new(0.42, -16, 1, 0)
                    local v = new("TextLabel", { Position = UDim2.new(0.42, 0, 0, 0), Size = UDim2.new(0.58, -16, 1, 0), BackgroundTransparency = 1,
                        Text = tostring(value or ""), Font = FONT, TextSize = 15, TextXAlignment = RIGHT,
                        TextTruncate = Enum.TextTruncate.AtEnd }, row)
                    bind(v, "TextColor3", "Dim")
                    return { Set = function(x) v.Text = tostring(x) end }
                end

                -- ── Paragraph ──
                function S:Paragraph(text)
                    local row = mkRow(10, true)
                    local l = new("TextLabel", { Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -32, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
                        BackgroundTransparency = 1, Text = text, Font = FONT, TextSize = 14, TextWrapped = true,
                        TextXAlignment = LEFT, TextYAlignment = Enum.TextYAlignment.Top }, row)
                    bind(l, "TextColor3", "Dim")
                    new("UIPadding", { PaddingTop = UDim.new(0, 14), PaddingBottom = UDim.new(0, 14) }, l)
                end

                -- ── TextBox ──
                function S:TextBox(text, placeholder, cb)
                    local BW = 150
                    local row = mkRow(54)
                    rowLabel(row, text, BW)
                    local box = new("TextBox", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0), Size = UDim2.fromOffset(BW, 38),
                        BorderSizePixel = 0, Text = "", PlaceholderText = placeholder or "...", Font = FONT, TextSize = 15,
                        ClearTextOnFocus = false, TextTruncate = Enum.TextTruncate.AtEnd }, row)
                    corner(box, 10); bind(box, "BackgroundColor3", "Control"); bind(box, "TextColor3", "Text"); bind(box, "PlaceholderColor3", "Dim")
                    new("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, box)
                    box.FocusLost:Connect(function() if cb then cb(box.Text) end end)
                    return { Get = function() return box.Text end, Set = function(v) box.Text = v end }
                end

                -- ── Keybind ──
                function S:Keybind(text, default, cb, flag)
                    local BW = 116
                    local row = mkRow(54)
                    rowLabel(row, text, BW)
                    local box = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0), Size = UDim2.fromOffset(BW, 38),
                        AutoButtonColor = false, Text = "", Font = FONT_B, TextSize = 15, BorderSizePixel = 0 }, row)
                    corner(box, 10); bind(box, "BackgroundColor3", "Control"); bind(box, "TextColor3", "Dim")
                    local key = default
                    box.Text = key and key.Name or "None"
                    local waiting = false
                    local obj = {}
                    function obj.Get() return key and key.Name or "None" end
                    function obj.Set(name, silent)
                        local ok, kc = pcall(function() return Enum.KeyCode[name] end)
                        if ok and kc then key = kc; box.Text = name; if cb and not silent then cb(kc) end end
                    end
                    box.MouseButton1Click:Connect(function()
                        waiting = true; box.Text = "..."
                    end)
                    table.insert(W._conns, UIS.InputBegan:Connect(function(input)
                        if waiting and input.KeyCode ~= Enum.KeyCode.Unknown then
                            waiting = false
                            if input.KeyCode ~= Enum.KeyCode.Escape then
                                key = input.KeyCode
                                if cb then cb(key) end
                            end
                            box.Text = key and key.Name or "None"
                        end
                    end))
                    register(flag, obj.Get, obj.Set)
                    return obj
                end

                -- ── ColorPicker ──
                function S:ColorPicker(text, default, cb, flag)
                    local row = mkRow(52)
                    rowLabel(row, text, 56)
                    local sw = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0), Size = UDim2.fromOffset(42, 26),
                        AutoButtonColor = false, Text = "", BorderSizePixel = 0 }, row)
                    corner(sw, 8); stroke(sw, "Stroke", 2)
                    local color = default
                    sw.BackgroundColor3 = color
                    local obj = {}
                    function obj.Set(c, silent)
                        if type(c) == "string" then c = hex(c) end
                        color = c; sw.BackgroundColor3 = c
                        if cb and not silent then cb(c) end
                    end
                    function obj.Get() return toHex(color) end
                    sw.MouseButton1Click:Connect(function()
                        if currentPopup then closePopup(); return end
                        local pop = openPopup(sw, 236, 184, nil, true)
                        local h, s, v = color:ToHSV()
                        local sv = new("Frame", { Position = UDim2.fromOffset(14, 14), Size = UDim2.fromOffset(208, 120), BorderSizePixel = 0, ZIndex = 52 }, pop)
                        corner(sv, 8)
                        local white = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 52 }, sv)
                        corner(white, 8)
                        new("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }) }, white)
                        local black = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = BLACK, BorderSizePixel = 0, ZIndex = 53 }, sv)
                        corner(black, 8)
                        new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }) }, black)
                        local svKnob = new("Frame", { Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, ZIndex = 55 }, sv)
                        corner(svKnob, 7); new("UIStroke", { Color = WHITE, Thickness = 2 }, svKnob)
                        local hue = new("Frame", { Position = UDim2.fromOffset(14, 148), Size = UDim2.fromOffset(208, 18), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 52 }, pop)
                        corner(hue, 9)
                        local seq = {}
                        for i = 0, 6 do table.insert(seq, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1))) end
                        new("UIGradient", { Color = ColorSequence.new(seq) }, hue)
                        local hKnob = new("Frame", { Size = UDim2.fromOffset(8, 24), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(h, 0.5),
                            BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 55 }, hue)
                        corner(hKnob, 4); new("UIStroke", { Color = BLACK, Thickness = 1, Transparency = 0.5 }, hKnob)

                        local function refreshPicker()
                            sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                            svKnob.Position = UDim2.fromScale(s, 1 - v)
                            hKnob.Position = UDim2.fromScale(h, 0.5)
                            local c = Color3.fromHSV(h, s, v)
                            color = c; sw.BackgroundColor3 = c
                            if cb then cb(c) end
                        end
                        refreshPicker()
                        local mode = nil
                        local function track(pos)
                            if mode == "sv" then
                                s = math.clamp((pos.X - sv.AbsolutePosition.X) / math.max(sv.AbsoluteSize.X, 1), 0, 1)
                                v = 1 - math.clamp((pos.Y - sv.AbsolutePosition.Y) / math.max(sv.AbsoluteSize.Y, 1), 0, 1)
                                refreshPicker()
                            elseif mode == "hue" then
                                h = math.clamp((pos.X - hue.AbsolutePosition.X) / math.max(hue.AbsoluteSize.X, 1), 0, 1)
                                refreshPicker()
                            end
                        end
                        local function begin(which)
                            return function(input)
                                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                                    mode = which; track(input.Position)
                                end
                            end
                        end
                        sv.InputBegan:Connect(begin("sv"))
                        hue.InputBegan:Connect(begin("hue"))
                        local c1 = UIS.InputChanged:Connect(function(input)
                            if mode and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                                track(input.Position)
                            end
                        end)
                        local c2 = UIS.InputEnded:Connect(function(input)
                            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then mode = nil end
                        end)
                        W._onPopupClose = function() c1:Disconnect(); c2:Disconnect() end
                    end)
                    register(flag, obj.Get, obj.Set)
                    return obj
                end

                return S
            end

            table.insert(W.Tabs, T)
            if #W.Tabs == 1 then selectTab(T, true) end
            return T
        end

        -- ───── سحب النافذة (داخل حدود الشاشة دائمًا) ─────
        local dragging, dragStart, startCx, startCy = false, nil, 0, 0
        dragArea.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragStart = input.Position
                startCx, startCy = cx, cy
                closePopup()
            end
        end)
        table.insert(W._conns, UIS.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local d = input.Position - dragStart
                cx, cy = clampCenter(pxW, pxH, startCx + d.X, startCy + d.Y)
                outer.Position = UDim2.new(0.5, cx, 0.5, cy)
            end
        end))
        table.insert(W._conns, UIS.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
        end))

        -- ───── تصغير إلى شريط (تبقى الزاوية العلوية ثابتة) ─────
        local minimized = false
        function W:SetMinimized(v)
            if destroyed or v == minimized then return end
            minimized = v
            closePopup()
            minIcon.Set(v and "maximize-2" or "minus")
            if v then
                tabLbl.Visible, divider.Visible = false, false
                apply(PILL_W, HEADER_H, curS, "topleft", 0.3)
                task.delay(0.32, function() if minimized and not destroyed then body.Visible = false end end)
            else
                body.Visible, tabLbl.Visible, divider.Visible = true, true, true
                apply(DW, DH, curS, "topleft", 0.32)
            end
        end
        minBtn.MouseButton1Click:Connect(function() W:SetMinimized(not minimized) end)

        -- ───── إظهار/إخفاء بالاختصار (حركة تكبير ناعمة) ─────
        local visible = true
        function W:SetVisible(v)
            if destroyed or v == visible then return end
            visible = v
            closePopup()
            if v then
                outer.Visible = true
                uiscale.Scale = curS * 0.9
                outer.Size = UDim2.fromOffset(pxW * 0.9, pxH * 0.9)
                tween(uiscale, { Scale = curS }, 0.3, Enum.EasingStyle.Back)
                tween(outer, { Size = UDim2.fromOffset(pxW, pxH) }, 0.3, Enum.EasingStyle.Back)
            else
                tween(uiscale, { Scale = curS * 0.9 }, 0.16)
                tween(outer, { Size = UDim2.fromOffset(pxW * 0.9, pxH * 0.9) }, 0.16)
                task.delay(0.17, function()
                    if destroyed or visible then return end
                    outer.Visible = false
                    uiscale.Scale = curS
                    outer.Size = UDim2.fromOffset(pxW, pxH)
                end)
            end
        end
        function W:Toggle() W:SetVisible(not visible) end

        W.ToggleKey = opts.ToggleKey
        table.insert(W._conns, UIS.InputBegan:Connect(function(input, processed)
            if not processed and W.ToggleKey and input.KeyCode == W.ToggleKey then W:Toggle() end
        end))

        -- ───── نافذة التأكيد ─────
        local dialogOpen = false
        local function confirmDialog(cfg)
            if dialogOpen or destroyed then return end
            dialogOpen = true
            closePopup()
            local DLW, DLH = 440, 244
            local a = screenSize()
            local fit = math.clamp(math.min(curS, (a.X - 24) / DLW, (a.Y - 24) / DLH), 0.5, 1.5)

            local overlay = new("TextButton", { Name = "Dialog", Size = UDim2.fromScale(1, 1), BackgroundColor3 = BLACK,
                BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 200 }, sg)
            local card = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(DLW, DLH), BorderSizePixel = 0, Active = true }, overlay)
            bind(card, "BackgroundColor3", "Card"); corner(card, 18); stroke(card, "Stroke")
            local cs = new("UIScale", { Scale = fit * 0.88 }, card)

            local badge = new("Frame", { Position = UDim2.fromOffset(24, 24), Size = UDim2.fromOffset(48, 48), BorderSizePixel = 0 }, card)
            badge.BackgroundColor3 = DANGER
            badge.BackgroundTransparency = 0.8
            corner(badge, 14)
            local bi = makeIcon(badge, "triangle-alert", 26)
            bi.Box.AnchorPoint = Vector2.new(0.5, 0.5)
            bi.Box.Position = UDim2.fromScale(0.5, 0.5)
            bi.SetColor(DANGER)
            local tl = new("TextLabel", { Position = UDim2.fromOffset(86, 24), Size = UDim2.new(1, -110, 0, 48), BackgroundTransparency = 1,
                Text = cfg.title, Font = FONT_B, TextSize = 22, TextXAlignment = LEFT, TextTruncate = Enum.TextTruncate.AtEnd }, card)
            bind(tl, "TextColor3", "Text")
            local bl = new("TextLabel", { Position = UDim2.fromOffset(24, 88), Size = UDim2.new(1, -48, 0, 76), BackgroundTransparency = 1,
                Text = cfg.body, Font = FONT, TextSize = 16, TextWrapped = true, TextXAlignment = LEFT, TextYAlignment = Enum.TextYAlignment.Top }, card)
            bind(bl, "TextColor3", "Dim")

            local row = new("Frame", { Position = UDim2.fromOffset(24, DLH - 24 - 48), Size = UDim2.new(1, -48, 0, 48), BackgroundTransparency = 1 }, card)
            new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, row)

            local closing = false
            local function close(after)
                if closing then return end
                closing = true
                tween(overlay, { BackgroundTransparency = 1 }, 0.18)
                tween(cs, { Scale = fit * 0.9 }, 0.18)
                task.delay(0.2, function()
                    dialogOpen = false
                    if overlay.Parent then overlay:Destroy() end
                    prune()
                    if after then after() end
                end)
            end
            local function dlgBtn(order, text, danger, cb)
                local b = new("TextButton", { LayoutOrder = order, Size = UDim2.new(0.5, -6, 1, 0), AutoButtonColor = false, Text = text,
                    Font = FONT_B, TextSize = 17, BorderSizePixel = 0 }, row)
                corner(b, 12)
                if danger then
                    b.BackgroundColor3, b.TextColor3 = DANGER, WHITE
                else
                    bind(b, "BackgroundColor3", "Control"); bind(b, "TextColor3", "Text")
                end
                b.MouseEnter:Connect(function()
                    tween(b, { BackgroundColor3 = danger and DANGER:Lerp(WHITE, 0.15) or theme.Stroke }, 0.12)
                end)
                b.MouseLeave:Connect(function()
                    tween(b, { BackgroundColor3 = danger and DANGER or theme.Control }, 0.14)
                end)
                b.MouseButton1Click:Connect(cb)
            end
            dlgBtn(1, cfg.cancel or "Cancel", false, function() close() end)
            dlgBtn(2, cfg.ok or "OK", true, function() close(cfg.onOk) end)
            overlay.MouseButton1Click:Connect(function() close() end)

            tween(overlay, { BackgroundTransparency = 0.45 }, 0.22)
            tween(cs, { Scale = fit }, 0.32, Enum.EasingStyle.Back)
        end

        -- ───── الإغلاق: تحذير ثم إخفاء كامل وإنهاء السكربت ─────
        function W:Close()
            if destroyed then return end
            closePopup()
            tween(uiscale, { Scale = curS * 0.85 }, 0.2)
            tween(outer, { Size = UDim2.fromOffset(pxW * 0.85, pxH * 0.85) }, 0.2)
            task.delay(0.22, function()
                if destroyed then return end
                if opts.OnClose then pcall(opts.OnClose) end
                W:Destroy()
            end)
        end
        function W:RequestClose()
            confirmDialog({
                title = "Close " .. (opts.Title or "PulseUI") .. "?",
                body = opts.CloseBody or "The interface will be closed and every script feature will be stopped. Do you want to continue?",
                cancel = "Cancel", ok = "Close",
                onOk = function() W:Close() end,
            })
        end
        closeBtn.MouseButton1Click:Connect(function() W:RequestClose() end)

        -- ───── إشعارات مكدّسة (كل إشعار له مؤقته الخاص وشريط تقدّم) ─────
        local toastHost = new("Frame", { Name = "Toasts", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 20),
            Size = UDim2.fromOffset(344, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 150 }, sg)
        toastScale = new("UIScale", { Scale = math.clamp(curS, 0.85, 1.3) }, toastHost)
        new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Right }, toastHost)
        local toastN, toastList = 0, {}
        local WARN = Color3.fromRGB(255, 170, 40)

        -- kind: "info" (افتراضي) | "warning" ؛ title اختياري (سطر صغير فوق الرسالة)
        function W:Notify(text, dur, kind, title)
            if destroyed then return end
            dur = dur or 3
            local warn = (kind == "warning")
            local col = warn and WARN or theme.Accent
            local H = title and 66 or 56
            toastN = toastN + 1
            if #toastList >= 6 then table.remove(toastList, 1).dismiss() end

            local slot = new("Frame", { LayoutOrder = toastN, Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1 }, toastHost)
            local card = new("TextButton", { Size = UDim2.new(1, 0, 0, H), Position = UDim2.fromOffset(380, 0),
                AutoButtonColor = false, Text = "", BorderSizePixel = 0 }, slot)
            bind(card, "BackgroundColor3", "Card"); corner(card, 14)
            local st = stroke(card, "Stroke")
            local fades = {}
            local function reg(inst, prop, base) fades[#fades + 1] = { inst, prop, base } end
            reg(card, "BackgroundTransparency", 0); reg(st, "Transparency", 0)

            local badge = new("Frame", { Position = UDim2.fromOffset(12, (H - 38) / 2), Size = UDim2.fromOffset(38, 38),
                BorderSizePixel = 0, BackgroundColor3 = col, BackgroundTransparency = 0.8 }, card)
            corner(badge, 11); reg(badge, "BackgroundTransparency", 0.8)
            local ic = makeIcon(badge, warn and "triangle-alert" or "bell", 22)
            ic.Box.AnchorPoint = Vector2.new(0.5, 0.5)
            ic.Box.Position = UDim2.fromScale(0.5, 0.5)
            ic.SetColor(col)
            reg(ic.Img, "ImageTransparency", 0); reg(ic.Txt, "TextTransparency", 0)

            if title then
                local tl = new("TextLabel", { Position = UDim2.fromOffset(62, 9), Size = UDim2.new(1, -76, 0, 18), BackgroundTransparency = 1,
                    Text = string.upper(title), Font = FONT_B, TextSize = 12, TextColor3 = col, TextXAlignment = LEFT,
                    TextTruncate = Enum.TextTruncate.AtEnd }, card)
                reg(tl, "TextTransparency", 0)
            end
            local ml = new("TextLabel", { Position = UDim2.fromOffset(62, title and 27 or 0), Size = UDim2.new(1, -76, 0, title and 26 or H),
                BackgroundTransparency = 1, Text = text, Font = FONT_B, TextSize = 16, TextXAlignment = LEFT,
                TextTruncate = Enum.TextTruncate.AtEnd }, card)
            bind(ml, "TextColor3", "Text"); reg(ml, "TextTransparency", 0)

            local barBg = new("Frame", { Position = UDim2.new(0, 14, 1, -6), Size = UDim2.new(1, -28, 0, 3), BorderSizePixel = 0 }, card)
            bind(barBg, "BackgroundColor3", "Control"); corner(barBg, 2); reg(barBg, "BackgroundTransparency", 0)
            local fill = new("Frame", { Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, BackgroundColor3 = col }, barBg)
            corner(fill, 2); reg(fill, "BackgroundTransparency", 0)

            local entry, gone = {}, false
            function entry.dismiss()
                if gone then return end
                gone = true
                for i, e in ipairs(toastList) do
                    if e == entry then table.remove(toastList, i) break end
                end
                for _, f in ipairs(fades) do tween(f[1], { [f[2]] = 1 }, 0.22) end
                tween(card, { Position = UDim2.fromOffset(380, 0) }, 0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                tween(slot, { Size = UDim2.new(1, 0, 0, 0) }, 0.3)
                task.delay(0.34, function() if slot.Parent then slot:Destroy() end end)
            end
            toastList[#toastList + 1] = entry
            card.MouseButton1Click:Connect(entry.dismiss)

            for _, f in ipairs(fades) do f[1][f[2]] = 1 end
            tween(slot, { Size = UDim2.new(1, 0, 0, H) }, 0.3)
            tween(card, { Position = UDim2.fromOffset(0, 0) }, 0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            for _, f in ipairs(fades) do tween(f[1], { [f[2]] = f[3] }, 0.28) end
            tween(fill, { Size = UDim2.new(0, 0, 1, 0) }, dur, Enum.EasingStyle.Linear)
            task.delay(dur, entry.dismiss)
        end

        -- ───── ثيمات وألوان مخصصة ─────
        function W:SetPreset(name)
            setPreset(name); applyTheme()
        end
        function W:SetColor(key, c)
            theme[key] = c; derive(theme); applyTheme()
        end

        -- ───── حفظ وتحميل الإعدادات ─────
        local FOLDER = opts.Folder or "PulseUI"
        local fsOK = (type(writefile) == "function") and (type(readfile) == "function")
        local function path(name) return FOLDER .. "/" .. name .. ".json" end
        function W:ListConfigs()
            local out = {}
            if not fsOK or type(listfiles) ~= "function" then return out end
            pcall(function()
                if type(isfolder) == "function" and not isfolder(FOLDER) then return end
                for _, f in ipairs(listfiles(FOLDER)) do
                    local n = tostring(f):match("([^/\\]+)%.json$")
                    if n then table.insert(out, n) end
                end
            end)
            table.sort(out)
            return out
        end
        function W:SaveConfig(name)
            if not fsOK then return false, "file functions unavailable" end
            if not name or name == "" then return false, "enter a config name" end
            local data = {}
            for k, f in pairs(W.Flags) do data[k] = f.get() end
            local ok, err = pcall(function()
                if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(FOLDER) then makefolder(FOLDER) end
                writefile(path(name), HttpService:JSONEncode(data))
            end)
            return ok, err
        end
        function W:LoadConfig(name)
            if not fsOK then return false, "file functions unavailable" end
            local ok, data = pcall(function() return HttpService:JSONDecode(readfile(path(name))) end)
            if not ok or type(data) ~= "table" then return false, "cannot read config" end
            for k, v in pairs(data) do
                local f = W.Flags[k]
                if f then pcall(f.set, v) end
            end
            return true
        end
        function W:DeleteConfig(name)
            if not fsOK or type(delfile) ~= "function" then return false, "delete unavailable" end
            return pcall(function() delfile(path(name)) end)
        end

        function W:Destroy()
            if destroyed then return end
            destroyed = true
            for _, c in ipairs(W._conns) do pcall(function() c:Disconnect() end) end
            if W._onPopupClose then pcall(W._onPopupClose); W._onPopupClose = nil end
            pcall(function() sg:Destroy() end)
        end

        -- حركة ظهور ناعمة عند التشغيل
        uiscale.Scale = curS * 0.9
        outer.Size = UDim2.fromOffset(pxW * 0.9, pxH * 0.9)
        tween(uiscale, { Scale = curS }, 0.4, Enum.EasingStyle.Back)
        tween(outer, { Size = UDim2.fromOffset(pxW, pxH) }, 0.4, Enum.EasingStyle.Back)

        return W
    end
end

return PulseUI
