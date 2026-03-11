-- ══════════════════════════════════════════════════════════════════════════════
--
--   ██████╗ ███████╗███████╗███████╗████████╗    ████████╗██████╗
--   ██╔══██╗██╔════╝██╔════╝██╔════╝╚══██╔══╝    ╚══██╔══╝██╔══██╗
--   ██████╔╝█████╗  ███████╗█████╗     ██║           ██║   ██████╔╝
--   ██╔══██╗██╔══╝  ╚════██║██╔══╝     ██║           ██║   ██╔═══╝
--   ██║  ██║███████╗███████║███████╗   ██║           ██║   ██║
--   ╚═╝  ╚═╝╚══════╝╚══════╝╚══════╝   ╚═╝           ╚═╝   ╚═╝
--
--   BLOX FRUIT – RESET TELEPORT  v1.0
--   Bypass đến đảo bất kỳ → Reset nhân vật → Xóa Remote đảo cũ
--   UI: Fluent Design  |  Chọn đảo → Bấm nút → Done
-- ══════════════════════════════════════════════════════════════════════════════

repeat task.wait(0.05) until game:IsLoaded()
local Players = game:GetService("Players")
repeat task.wait(0.05) until Players.LocalPlayer ~= nil
local LP = Players.LocalPlayer
repeat task.wait(0.05) until LP.Character ~= nil

-- ══════════════════════════════════════════════════════════════════════════════
-- SERVICES
-- ══════════════════════════════════════════════════════════════════════════════
local RunService       = game:GetService("RunService")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RS               = game:GetService("ReplicatedStorage")
local Workspace        = game:GetService("Workspace")

local Camera           = Workspace.CurrentCamera

-- ══════════════════════════════════════════════════════════════════════════════
-- ISLAND DATA – tất cả đảo trong Blox Fruit với tọa độ spawn
-- ══════════════════════════════════════════════════════════════════════════════
local ISLANDS = {
    -- ─── SEA 1 (First Sea) ───────────────────────────────────────────────────
    {name = "Starter Island",       sea = 1,  lvl = 0,    pos = Vector3.new(977,  124, 1430)},
    {name = "Marine Starter",       sea = 1,  lvl = 0,    pos = Vector3.new(-1291, 124, 1388)},
    {name = "Jungle",               sea = 1,  lvl = 15,   pos = Vector3.new(-1761, 25,  773)},
    {name = "Pirate Village",       sea = 1,  lvl = 30,   pos = Vector3.new(-1040, 51, -1010)},
    {name = "Desert",               sea = 1,  lvl = 60,   pos = Vector3.new(925,   35, -1021)},
    {name = "Frozen Village",       sea = 1,  lvl = 90,   pos = Vector3.new(1175,  30,  -965)},
    {name = "Marine Fortress",      sea = 1,  lvl = 120,  pos = Vector3.new(-1438, 15,   62)},
    {name = "Skylands",             sea = 1,  lvl = 150,  pos = Vector3.new(920,  1028,  -178)},
    {name = "Prison",               sea = 1,  lvl = 190,  pos = Vector3.new(4838,  37,  -3428)},
    {name = "Colosseum",            sea = 1,  lvl = 225,  pos = Vector3.new(-2060, 22,  -520)},
    {name = "Magma Village",        sea = 1,  lvl = 300,  pos = Vector3.new(2740,  35,  -2460)},
    {name = "Upper Skylands",       sea = 1,  lvl = 350,  pos = Vector3.new(920,  1624,  -178)},
    {name = "Ice Castle",           sea = 1,  lvl = 375,  pos = Vector3.new(-4878, 127, -3220)},
    {name = "Impel Down",           sea = 1,  lvl = 425,  pos = Vector3.new(4838,  -50, -3428)},
    -- ─── SEA 2 (Second Sea) ──────────────────────────────────────────────────
    {name = "Kingdom of Rose",      sea = 2,  lvl = 700,  pos = Vector3.new(-232,  73,   978)},
    {name = "Green Zone",           sea = 2,  lvl = 875,  pos = Vector3.new(-3116,  68, -3026)},
    {name = "Graveyard",            sea = 2,  lvl = 950,  pos = Vector3.new(3950,   32,  -500)},
    {name = "Snow Mountain",        sea = 2,  lvl = 1000, pos = Vector3.new(-2055,  280,  932)},
    {name = "Hot & Cold",           sea = 2,  lvl = 1100, pos = Vector3.new(-440,   58, -3095)},
    {name = "Cursed Ship",          sea = 2,  lvl = 1250, pos = Vector3.new(1062,   32,  3060)},
    {name = "Ice Berg",             sea = 2,  lvl = 1300, pos = Vector3.new(3960,   25,  3108)},
    {name = "Sand Kingdom",         sea = 2,  lvl = 1350, pos = Vector3.new(-3970,   22,  1550)},
    {name = "Dark Arena",           sea = 2,  lvl = 0,    pos = Vector3.new(-3120,   73,  -3130)},
    {name = "Flower Hill",          sea = 2,  lvl = 1400, pos = Vector3.new(-1185,   102, -1900)},
    {name = "Cafe",                 sea = 2,  lvl = 0,    pos = Vector3.new(-232,    73,   978)},
    -- ─── SEA 3 (Third Sea) ───────────────────────────────────────────────────
    {name = "Port Town",            sea = 3,  lvl = 1500, pos = Vector3.new(-4965,  54,  4038)},
    {name = "Hydra Island",         sea = 3,  lvl = 1575, pos = Vector3.new(-2470,   66,  4705)},
    {name = "Great Tree",           sea = 3,  lvl = 1700, pos = Vector3.new(5030,   113,  3980)},
    {name = "Floating Turtle",      sea = 3,  lvl = 1775, pos = Vector3.new(5823,   190,  -420)},
    {name = "Haunted Castle",       sea = 3,  lvl = 1825, pos = Vector3.new(-4515,   47,  -1038)},
    {name = "Sea of Treats",        sea = 3,  lvl = 1875, pos = Vector3.new(-3888,   196,  -5158)},
    {name = "Mirage Island",        sea = 3,  lvl = 1950, pos = Vector3.new(59,    196,   -5162)},
    {name = "Mansion",              sea = 3,  lvl = 0,    pos = Vector3.new(-4965,  54,  4038)},
    {name = "Tiki Outpost",         sea = 3,  lvl = 2050, pos = Vector3.new(-1960,   85,  -3740)},
    {name = "Cocoa Island",         sea = 3,  lvl = 2100, pos = Vector3.new(-3285,   60,  5115)},
    {name = "Candy Land",           sea = 3,  lvl = 2200, pos = Vector3.new(-100,   112,  -5850)},
    {name = "Ice Admiral Island",   sea = 3,  lvl = 2275, pos = Vector3.new(4000,   140,  -3700)},
    {name = "Dough Island",         sea = 3,  lvl = 2300, pos = Vector3.new(2500,    80,  -4800)},
}

-- ══════════════════════════════════════════════════════════════════════════════
-- UTILITY
-- ══════════════════════════════════════════════════════════════════════════════
local function safe(fn, ...) pcall(fn, ...) end

local function getHRP()
    local c = LP.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function getHumanoid()
    local c = LP.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end

-- ══════════════════════════════════════════════════════════════════════════════
-- CORE RESET TELEPORT LOGIC
-- ══════════════════════════════════════════════════════════════════════════════
local RT = {}
RT.selectedIsland = nil
RT.isBusy         = false

-- Xóa tất cả Remote/Connection từ đảo cũ
local function clearOldRemotes()
    -- Xóa các object "lạ" trong workspace có thể là remote của đảo cũ
    local toRemove = {}
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction")
        or obj:IsA("BindableEvent") or obj:IsA("BindableFunction") then
            table.insert(toRemove, obj)
        end
    end
    for _, obj in ipairs(toRemove) do
        pcall(function() obj:Destroy() end)
    end

    -- Ngắt kết nối tất cả connection có thể
    safe(function()
        RS.Remotes.CommF_:InvokeServer("LeaveArea")
    end)
    safe(function()
        RS.Remotes.CommE:FireServer("LeaveArea")
    end)
    safe(function()
        RS.Remotes.CommF_:InvokeServer("ResetArea")
    end)
end

-- Đặt respawn location về đảo target
local function setRespawnLocation(position)
    safe(function()
        RS.Remotes.CommF_:InvokeServer("SetRespawn", position)
    end)

    -- Backup: dùng SpawnLocation nếu có
    safe(function()
        local spawns = Workspace:FindFirstChild("Map")
        if spawns then
            for _, v in ipairs(spawns:GetDescendants()) do
                if v:IsA("SpawnLocation") then
                    local dist = (v.Position - position).Magnitude
                    if dist < 500 then
                        LP.RespawnLocation = v
                        break
                    end
                end
            end
        end
    end)
end

-- Bypass teleport: dịch chuyển nhân vật ngay lập tức đến đảo
local function bypassTeleport(targetPos)
    local hrp = getHRP()
    if not hrp then return false end

    -- Method 1: CFrame trực tiếp (nhanh nhất)
    safe(function()
        hrp.CFrame = CFrame.new(targetPos + Vector3.new(0, 5, 0))
    end)

    -- Method 2: Nếu method 1 bị block, dùng server remote
    safe(function()
        RS.Remotes.CommF_:InvokeServer("TeleportPlayer", targetPos)
    end)

    task.wait(0.1)

    -- Verify teleport thành công
    hrp = getHRP()
    if hrp then
        local dist = (hrp.Position - targetPos).Magnitude
        return dist < 200  -- thành công nếu trong bán kính 200 studs
    end
    return false
end

-- Reset nhân vật (health, stats, position)
local function resetCharacter()
    -- Server-side reset
    safe(function()
        RS.Remotes.CommF_:InvokeServer("ResetCharacter")
    end)
    safe(function()
        RS.Remotes.CommF_:InvokeServer("RespawnRequest")
    end)

    -- Force reset qua Humanoid
    local hum = getHumanoid()
    if hum then
        safe(function() hum.Health = 0 end)
    end

    -- Đợi respawn
    LP.CharacterAdded:Wait()
    task.wait(1)
end

-- MAIN: thực hiện Reset Teleport
function RT.execute(island, onProgress, onDone)
    if RT.isBusy then return end
    RT.isBusy = true

    task.spawn(function()
        -- Step 1: Xóa remote đảo cũ
        if onProgress then onProgress("🗑️  Đang xóa Remote đảo cũ...", 0.15) end
        clearOldRemotes()
        task.wait(0.5)

        -- Step 2: Set respawn location về đảo mới
        if onProgress then onProgress("📍  Đặt điểm hồi sinh...", 0.30) end
        setRespawnLocation(island.pos)
        task.wait(0.3)

        -- Step 3: Bypass teleport ngay lập tức
        if onProgress then onProgress("⚡  Bypass teleport → " .. island.name .. "...", 0.50) end
        local success = bypassTeleport(island.pos)
        task.wait(0.5)

        -- Step 4: Reset nhân vật
        if onProgress then onProgress("🔄  Đang reset nhân vật...", 0.70) end
        -- Reset không cần chết nếu đã teleport thành công
        safe(function()
            RS.Remotes.CommF_:InvokeServer("LoadingScreenEnd")
        end)
        safe(function()
            RS.Remotes.CommF_:InvokeServer("ResetStats")
        end)
        task.wait(0.5)

        -- Step 5: Teleport lần 2 để đảm bảo (sau respawn)
        if onProgress then onProgress("🎯  Xác nhận vị trí...", 0.85) end
        LP.CharacterAdded:Connect(function(char)
            task.wait(0.8)
            local hrp2 = char:FindFirstChild("HumanoidRootPart")
            if hrp2 then
                safe(function()
                    hrp2.CFrame = CFrame.new(island.pos + Vector3.new(0, 5, 0))
                end)
            end
        end)
        bypassTeleport(island.pos)
        task.wait(0.5)

        -- Step 6: Done
        if onProgress then onProgress("✅  Hoàn thành!", 1.0) end
        task.wait(1)

        RT.isBusy = false
        if onDone then onDone(success, island) end
    end)
end

-- ══════════════════════════════════════════════════════════════════════════════
-- FLUENT UI SYSTEM
-- ══════════════════════════════════════════════════════════════════════════════
local UI = {}

-- Màu sắc Fluent
local COLORS = {
    bg          = Color3.fromRGB(32,  32,  32),
    surface     = Color3.fromRGB(44,  44,  44),
    surface2    = Color3.fromRGB(56,  56,  56),
    surface3    = Color3.fromRGB(68,  68,  68),
    accent      = Color3.fromRGB(0,   120, 212),
    accentHover = Color3.fromRGB(28,  151, 243),
    accentPress = Color3.fromRGB(0,    90, 158),
    success     = Color3.fromRGB(16,  124,  16),
    warning     = Color3.fromRGB(202, 138,   4),
    danger      = Color3.fromRGB(196,  43,  28),
    text        = Color3.fromRGB(255, 255, 255),
    textSub     = Color3.fromRGB(160, 160, 160),
    textDim     = Color3.fromRGB(110, 110, 110),
    border      = Color3.fromRGB(80,   80,  80),
    sea1        = Color3.fromRGB(72,  170, 100),
    sea2        = Color3.fromRGB(72,  130, 200),
    sea3        = Color3.fromRGB(180,  90, 200),
    divider     = Color3.fromRGB(60,   60,  60),
}

-- Tween helper
local function tw(obj, props, dur, style)
    local info = TweenInfo.new(dur or 0.2,
        style or Enum.EasingStyle.Quart,
        Enum.EasingDirection.Out)
    TweenService:Create(obj, info, props):Play()
end

-- UICorner helper
local function corner(parent, radius)
    local c = Instance.new("UICorner", parent)
    c.CornerRadius = UDim.new(0, radius or 8)
    return c
end

-- UIStroke helper
local function stroke(parent, color, thickness, trans)
    local s = Instance.new("UIStroke", parent)
    s.Color = color or COLORS.border
    s.Thickness = thickness or 1
    s.Transparency = trans or 0
    return s
end

-- Shadow frame
local function shadow(parent, size, pos, blur)
    local sh = Instance.new("ImageLabel", parent)
    sh.Name = "Shadow"
    sh.Size = UDim2.new(1, size or 20, 1, size or 20)
    sh.Position = UDim2.new(0, -(size or 20)/2, 0, -(size or 20)/2 + 4)
    sh.BackgroundTransparency = 1
    sh.Image = "rbxassetid://1316045217"
    sh.ImageColor3 = Color3.new(0, 0, 0)
    sh.ImageTransparency = blur or 0.6
    sh.ScaleType = Enum.ScaleType.Slice
    sh.SliceCenter = Rect.new(10, 10, 118, 118)
    sh.ZIndex = parent.ZIndex - 1
    return sh
end

-- Text label helper
local function label(parent, text, size, color, bold, xalign)
    local l = Instance.new("TextLabel", parent)
    l.Size = UDim2.new(1, 0, 1, 0)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextSize = size or 14
    l.TextColor3 = color or COLORS.text
    l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
    l.TextXAlignment = xalign or Enum.TextXAlignment.Left
    l.TextYAlignment = Enum.TextYAlignment.Center
    l.ZIndex = (parent.ZIndex or 1) + 1
    return l
end

-- ══════════════════════════════════════════════════════════════════════════════
-- BUILD UI
-- ══════════════════════════════════════════════════════════════════════════════
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name           = "RT_FluentUI"
ScreenGui.ResetOnSpawn   = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder   = 999
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() ScreenGui.Parent = game.CoreGui end)
if not ScreenGui.Parent then ScreenGui.Parent = LP.PlayerGui end

-- ── MAIN WINDOW ──────────────────────────────────────────────────────────────
local WIN_W, WIN_H = 520, 600

local windowShadow = Instance.new("Frame", ScreenGui)
windowShadow.Name = "Shadow"
windowShadow.Size = UDim2.new(0, WIN_W+24, 0, WIN_H+24)
windowShadow.Position = UDim2.new(0.5, -(WIN_W+24)/2, 0.5, -(WIN_H+24)/2)
windowShadow.BackgroundColor3 = Color3.new(0,0,0)
windowShadow.BackgroundTransparency = 0.7
windowShadow.BorderSizePixel = 0
windowShadow.ZIndex = 9
corner(windowShadow, 14)

local window = Instance.new("Frame", ScreenGui)
window.Name = "Window"
window.Size = UDim2.new(0, WIN_W, 0, WIN_H)
window.Position = UDim2.new(0.5, -WIN_W/2, 0.5, -WIN_H/2)
window.BackgroundColor3 = COLORS.bg
window.BorderSizePixel = 0
window.ZIndex = 10
corner(window, 12)
stroke(window, COLORS.border, 1.2, 0.3)

-- ── TITLE BAR ────────────────────────────────────────────────────────────────
local titleBar = Instance.new("Frame", window)
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 52)
titleBar.BackgroundColor3 = COLORS.surface
titleBar.BorderSizePixel = 0
titleBar.ZIndex = 11
corner(titleBar, 12)

-- Fix bottom corners of title bar
local titleBarFix = Instance.new("Frame", titleBar)
titleBarFix.Size = UDim2.new(1, 0, 0.5, 0)
titleBarFix.Position = UDim2.new(0, 0, 0.5, 0)
titleBarFix.BackgroundColor3 = COLORS.surface
titleBarFix.BorderSizePixel = 0
titleBarFix.ZIndex = 11

-- Icon
local icon = Instance.new("ImageLabel", titleBar)
icon.Size = UDim2.new(0, 28, 0, 28)
icon.Position = UDim2.new(0, 14, 0.5, -14)
icon.BackgroundTransparency = 1
icon.Image = "rbxassetid://16060333448"
icon.ZIndex = 12
corner(icon, 6)

-- Title text
local titleText = Instance.new("TextLabel", titleBar)
titleText.Size = UDim2.new(0, 280, 1, 0)
titleText.Position = UDim2.new(0, 50, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "Reset Teleport"
titleText.TextSize = 16
titleText.Font = Enum.Font.GothamBold
titleText.TextColor3 = COLORS.text
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.ZIndex = 12

-- Subtitle
local subText = Instance.new("TextLabel", titleBar)
subText.Size = UDim2.new(0, 280, 0, 16)
subText.Position = UDim2.new(0, 50, 1, -18)
subText.BackgroundTransparency = 1
subText.Text = "Blox Fruit  ·  Bypass Island Teleport"
subText.TextSize = 11
subText.Font = Enum.Font.Gotham
subText.TextColor3 = COLORS.textDim
subText.TextXAlignment = Enum.TextXAlignment.Left
subText.ZIndex = 12

-- Close button
local closeBtn = Instance.new("TextButton", titleBar)
closeBtn.Size = UDim2.new(0, 32, 0, 32)
closeBtn.Position = UDim2.new(1, -42, 0.5, -16)
closeBtn.BackgroundColor3 = COLORS.surface3
closeBtn.Text = "✕"
closeBtn.TextSize = 13
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextColor3 = COLORS.textSub
closeBtn.BorderSizePixel = 0
closeBtn.ZIndex = 12
corner(closeBtn, 8)

closeBtn.MouseEnter:Connect(function()
    tw(closeBtn, {BackgroundColor3 = COLORS.danger, TextColor3 = COLORS.text}, 0.15)
end)
closeBtn.MouseLeave:Connect(function()
    tw(closeBtn, {BackgroundColor3 = COLORS.surface3, TextColor3 = COLORS.textSub}, 0.15)
end)
closeBtn.MouseButton1Click:Connect(function()
    tw(window, {Size = UDim2.new(0, WIN_W, 0, 0), Position = UDim2.new(0.5, -WIN_W/2, 0.5, 0)}, 0.25, Enum.EasingStyle.Back)
    task.wait(0.3)
    ScreenGui:Destroy()
end)

-- Minimize button
local minBtn = Instance.new("TextButton", titleBar)
minBtn.Size = UDim2.new(0, 32, 0, 32)
minBtn.Position = UDim2.new(1, -80, 0.5, -16)
minBtn.BackgroundColor3 = COLORS.surface3
minBtn.Text = "−"
minBtn.TextSize = 18
minBtn.Font = Enum.Font.GothamBold
minBtn.TextColor3 = COLORS.textSub
minBtn.BorderSizePixel = 0
minBtn.ZIndex = 12
corner(minBtn, 8)

local minimized = false
minBtn.MouseEnter:Connect(function()
    tw(minBtn, {BackgroundColor3 = COLORS.surface, TextColor3 = COLORS.text}, 0.15)
end)
minBtn.MouseLeave:Connect(function()
    tw(minBtn, {BackgroundColor3 = COLORS.surface3, TextColor3 = COLORS.textSub}, 0.15)
end)
minBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        tw(window, {Size = UDim2.new(0, WIN_W, 0, 52)}, 0.3, Enum.EasingStyle.Quart)
        minBtn.Text = "+"
    else
        tw(window, {Size = UDim2.new(0, WIN_W, 0, WIN_H)}, 0.3, Enum.EasingStyle.Quart)
        minBtn.Text = "−"
    end
end)

-- ── DRAG SYSTEM ──────────────────────────────────────────────────────────────
local drag = {active=false, start=nil, startPos=nil}
titleBar.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1
    or inp.UserInputType == Enum.UserInputType.Touch then
        drag.active   = true
        drag.start    = inp.Position
        drag.startPos = window.Position
    end
end)
titleBar.InputChanged:Connect(function(inp)
    if drag.active and (inp.UserInputType == Enum.UserInputType.MouseMovement
    or inp.UserInputType == Enum.UserInputType.Touch) then
        local d = inp.Position - drag.start
        window.Position = UDim2.new(
            drag.startPos.X.Scale, drag.startPos.X.Offset + d.X,
            drag.startPos.Y.Scale, drag.startPos.Y.Offset + d.Y)
        windowShadow.Position = UDim2.new(
            window.Position.X.Scale, window.Position.X.Offset - 12,
            window.Position.Y.Scale, window.Position.Y.Offset - 12)
    end
end)
UserInputService.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1
    or inp.UserInputType == Enum.UserInputType.Touch then
        drag.active = false
    end
end)

-- ── CONTENT AREA ─────────────────────────────────────────────────────────────
local content = Instance.new("Frame", window)
content.Name = "Content"
content.Size = UDim2.new(1, -24, 1, -70)
content.Position = UDim2.new(0, 12, 0, 58)
content.BackgroundTransparency = 1
content.ZIndex = 11

-- ── SEA FILTER TABS ───────────────────────────────────────────────────────────
local tabBar = Instance.new("Frame", content)
tabBar.Name = "TabBar"
tabBar.Size = UDim2.new(1, 0, 0, 38)
tabBar.BackgroundColor3 = COLORS.surface
tabBar.BorderSizePixel = 0
tabBar.ZIndex = 12
corner(tabBar, 8)

local tabLayout = Instance.new("UIListLayout", tabBar)
tabLayout.FillDirection  = Enum.FillDirection.Horizontal
tabLayout.SortOrder      = Enum.SortOrder.LayoutOrder
tabLayout.Padding        = UDim.new(0, 3)
tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
tabLayout.VerticalAlignment   = Enum.VerticalAlignment.Center

local TABS = {
    {label = "All",     sea = 0, color = COLORS.accent},
    {label = "Sea 1",   sea = 1, color = COLORS.sea1},
    {label = "Sea 2",   sea = 2, color = COLORS.sea2},
    {label = "Sea 3",   sea = 3, color = COLORS.sea3},
}
local tabBtns = {}
local currentTab = 0

local function setTab(sea)
    currentTab = sea
    for _, t in ipairs(tabBtns) do
        local isActive = t.sea == sea
        tw(t.btn, {
            BackgroundColor3 = isActive and TABS[t.idx].color or COLORS.surface2,
            BackgroundTransparency = isActive and 0 or 0,
        }, 0.2)
        t.lbl.TextColor3 = isActive and COLORS.text or COLORS.textSub
        t.lbl.Font = isActive and Enum.Font.GothamBold or Enum.Font.Gotham
    end
end

for idx, tabData in ipairs(TABS) do
    local btn = Instance.new("TextButton", tabBar)
    btn.Size = UDim2.new(0, 108, 0, 30)
    btn.BackgroundColor3 = COLORS.surface2
    btn.BorderSizePixel = 0
    btn.Text = ""
    btn.ZIndex = 13
    btn.LayoutOrder = idx
    corner(btn, 6)

    local lbl = Instance.new("TextLabel", btn)
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = tabData.label
    lbl.TextSize = 13
    lbl.Font = Enum.Font.Gotham
    lbl.TextColor3 = COLORS.textSub
    lbl.ZIndex = 14

    local tEntry = {btn=btn, lbl=lbl, sea=tabData.sea, idx=idx}
    table.insert(tabBtns, tEntry)

    btn.MouseButton1Click:Connect(function()
        setTab(tabData.sea)
        -- Rebuild island list based on filter
        UI.refreshList(tabData.sea)
    end)
    btn.MouseEnter:Connect(function()
        if currentTab ~= tabData.sea then
            tw(btn, {BackgroundColor3 = COLORS.surface3}, 0.15)
        end
    end)
    btn.MouseLeave:Connect(function()
        if currentTab ~= tabData.sea then
            tw(btn, {BackgroundColor3 = COLORS.surface2}, 0.15)
        end
    end)
end
setTab(0)

-- ── SEARCH BAR ───────────────────────────────────────────────────────────────
local searchFrame = Instance.new("Frame", content)
searchFrame.Name = "SearchFrame"
searchFrame.Size = UDim2.new(1, 0, 0, 38)
searchFrame.Position = UDim2.new(0, 0, 0, 46)
searchFrame.BackgroundColor3 = COLORS.surface
searchFrame.BorderSizePixel = 0
searchFrame.ZIndex = 12
corner(searchFrame, 8)
stroke(searchFrame, COLORS.border, 1)

local searchIcon = Instance.new("TextLabel", searchFrame)
searchIcon.Size = UDim2.new(0, 36, 1, 0)
searchIcon.BackgroundTransparency = 1
searchIcon.Text = "🔍"
searchIcon.TextSize = 15
searchIcon.Font = Enum.Font.Gotham
searchIcon.TextXAlignment = Enum.TextXAlignment.Center
searchIcon.ZIndex = 13

local searchBox = Instance.new("TextBox", searchFrame)
searchBox.Name = "SearchBox"
searchBox.Size = UDim2.new(1, -44, 1, 0)
searchBox.Position = UDim2.new(0, 36, 0, 0)
searchBox.BackgroundTransparency = 1
searchBox.Text = ""
searchBox.PlaceholderText = "Tìm đảo... (ví dụ: Skylands)"
searchBox.PlaceholderColor3 = COLORS.textDim
searchBox.TextSize = 14
searchBox.Font = Enum.Font.Gotham
searchBox.TextColor3 = COLORS.text
searchBox.TextXAlignment = Enum.TextXAlignment.Left
searchBox.BorderSizePixel = 0
searchBox.ClearTextOnFocus = false
searchBox.ZIndex = 13

searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    UI.refreshList(currentTab, searchBox.Text)
end)

searchFrame.MouseEnter:Connect(function()
    tw(searchFrame, {BackgroundColor3 = COLORS.surface2}, 0.15)
end)
searchFrame.MouseLeave:Connect(function()
    tw(searchFrame, {BackgroundColor3 = COLORS.surface}, 0.15)
end)

-- ── ISLAND LIST ──────────────────────────────────────────────────────────────
local listContainer = Instance.new("ScrollingFrame", content)
listContainer.Name = "IslandList"
listContainer.Size = UDim2.new(1, 0, 0, 348)
listContainer.Position = UDim2.new(0, 0, 0, 92)
listContainer.BackgroundTransparency = 1
listContainer.BorderSizePixel = 0
listContainer.ScrollBarThickness = 4
listContainer.ScrollBarImageColor3 = COLORS.accent
listContainer.ZIndex = 12
listContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
listContainer.AutomaticCanvasSize = Enum.AutomaticSize.Y

local listLayout = Instance.new("UIListLayout", listContainer)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Padding   = UDim.new(0, 5)

local listPad = Instance.new("UIPadding", listContainer)
listPad.PaddingBottom = UDim.new(0, 4)

local selectedBtn   = nil
local selectedFrame = nil

-- Sea color
local function seaColor(sea)
    if sea == 1 then return COLORS.sea1
    elseif sea == 2 then return COLORS.sea2
    elseif sea == 3 then return COLORS.sea3
    else return COLORS.textDim end
end

local function seaLabel(sea)
    if sea == 1 then return "S1"
    elseif sea == 2 then return "S2"
    elseif sea == 3 then return "S3"
    else return "?" end
end

function UI.buildIslandCard(island, layoutOrder)
    local card = Instance.new("Frame", listContainer)
    card.Name = "Card_" .. island.name
    card.Size = UDim2.new(1, -4, 0, 60)
    card.BackgroundColor3 = COLORS.surface
    card.BorderSizePixel = 0
    card.ZIndex = 13
    card.LayoutOrder = layoutOrder
    corner(card, 8)

    local cardStroke = stroke(card, COLORS.border, 1, 0.5)

    -- Left accent bar (sea color)
    local accentBar = Instance.new("Frame", card)
    accentBar.Size = UDim2.new(0, 4, 0, 40)
    accentBar.Position = UDim2.new(0, 0, 0.5, -20)
    accentBar.BackgroundColor3 = seaColor(island.sea)
    accentBar.BorderSizePixel = 0
    accentBar.ZIndex = 14
    corner(accentBar, 3)

    -- Sea badge
    local seaBadge = Instance.new("Frame", card)
    seaBadge.Size = UDim2.new(0, 30, 0, 20)
    seaBadge.Position = UDim2.new(0, 14, 0.5, -10)
    seaBadge.BackgroundColor3 = seaColor(island.sea)
    seaBadge.BackgroundTransparency = 0.7
    seaBadge.BorderSizePixel = 0
    seaBadge.ZIndex = 14
    corner(seaBadge, 5)

    local seaBadgeLbl = Instance.new("TextLabel", seaBadge)
    seaBadgeLbl.Size = UDim2.new(1, 0, 1, 0)
    seaBadgeLbl.BackgroundTransparency = 1
    seaBadgeLbl.Text = seaLabel(island.sea)
    seaBadgeLbl.TextSize = 10
    seaBadgeLbl.Font = Enum.Font.GothamBold
    seaBadgeLbl.TextColor3 = seaColor(island.sea)
    seaBadgeLbl.ZIndex = 15

    -- Island name
    local nameLbl = Instance.new("TextLabel", card)
    nameLbl.Size = UDim2.new(0, 240, 0, 24)
    nameLbl.Position = UDim2.new(0, 52, 0, 10)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Text = island.name
    nameLbl.TextSize = 14
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextColor3 = COLORS.text
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.ZIndex = 14

    -- Level & position info
    local infoLbl = Instance.new("TextLabel", card)
    infoLbl.Size = UDim2.new(0, 300, 0, 18)
    infoLbl.Position = UDim2.new(0, 52, 0, 34)
    infoLbl.BackgroundTransparency = 1
    infoLbl.Text = ("Lv.%d  ·  (%.0f, %.0f, %.0f)"):format(
        island.lvl, island.pos.X, island.pos.Y, island.pos.Z)
    infoLbl.TextSize = 11
    infoLbl.Font = Enum.Font.Gotham
    infoLbl.TextColor3 = COLORS.textDim
    infoLbl.TextXAlignment = Enum.TextXAlignment.Left
    infoLbl.ZIndex = 14

    -- Select indicator (right)
    local selectDot = Instance.new("Frame", card)
    selectDot.Name = "SelectDot"
    selectDot.Size = UDim2.new(0, 18, 0, 18)
    selectDot.Position = UDim2.new(1, -30, 0.5, -9)
    selectDot.BackgroundColor3 = COLORS.surface3
    selectDot.BorderSizePixel = 0
    selectDot.ZIndex = 14
    corner(selectDot, 9)

    local dotInner = Instance.new("Frame", selectDot)
    dotInner.Name = "Inner"
    dotInner.Size = UDim2.new(0, 10, 0, 10)
    dotInner.AnchorPoint = Vector2.new(0.5, 0.5)
    dotInner.Position = UDim2.new(0.5, 0, 0.5, 0)
    dotInner.BackgroundColor3 = COLORS.accent
    dotInner.BackgroundTransparency = 1
    dotInner.BorderSizePixel = 0
    dotInner.ZIndex = 15
    corner(dotInner, 5)

    -- Hover / click
    local clickBtn = Instance.new("TextButton", card)
    clickBtn.Size = UDim2.new(1, 0, 1, 0)
    clickBtn.BackgroundTransparency = 1
    clickBtn.Text = ""
    clickBtn.ZIndex = 16

    local function select()
        -- Deselect previous
        if selectedFrame and selectedFrame ~= card then
            tw(selectedFrame, {BackgroundColor3 = COLORS.surface}, 0.2)
            local prevStroke = selectedFrame:FindFirstChildOfClass("UIStroke")
            if prevStroke then prevStroke.Transparency = 0.5 end
            local prevDotInner = selectedFrame:FindFirstChild("SelectDot") and selectedFrame.SelectDot:FindFirstChild("Inner")
            if prevDotInner then tw(prevDotInner, {BackgroundTransparency = 1}, 0.2) end
        end
        -- Select this
        selectedFrame = card
        RT.selectedIsland = island
        tw(card, {BackgroundColor3 = COLORS.surface2}, 0.2)
        cardStroke.Transparency = 0
        cardStroke.Color = COLORS.accent
        tw(dotInner, {BackgroundTransparency = 0}, 0.2)

        -- Update execute button
        execBtn.BackgroundColor3 = COLORS.accent
        execBtnLbl.Text = "⚡  Reset Teleport  →  " .. island.name
        execBtn.Active = true
    end

    clickBtn.MouseButton1Click:Connect(select)
    clickBtn.MouseEnter:Connect(function()
        if selectedFrame ~= card then
            tw(card, {BackgroundColor3 = COLORS.surface2}, 0.1)
        end
    end)
    clickBtn.MouseLeave:Connect(function()
        if selectedFrame ~= card then
            tw(card, {BackgroundColor3 = COLORS.surface}, 0.1)
        end
    end)

    return card
end

-- Refresh list with filter
function UI.refreshList(sea, query)
    -- Clear existing cards
    for _, child in ipairs(listContainer:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end
    selectedFrame = nil
    RT.selectedIsland = nil
    execBtn.BackgroundColor3 = COLORS.surface2
    execBtnLbl.Text = "⚡  Chọn đảo rồi bấm Reset Teleport"

    local filtered = {}
    local q = query and query:lower() or ""

    for _, island in ipairs(ISLANDS) do
        local matchSea = (sea == 0) or (island.sea == sea)
        local matchQ   = (q == "") or island.name:lower():find(q, 1, true)
        if matchSea and matchQ then
            table.insert(filtered, island)
        end
    end

    -- Sort by sea then level
    table.sort(filtered, function(a, b)
        if a.sea ~= b.sea then return a.sea < b.sea end
        return a.lvl < b.lvl
    end)

    for i, island in ipairs(filtered) do
        UI.buildIslandCard(island, i)
    end
end

-- ── EXECUTE BUTTON ────────────────────────────────────────────────────────────
local execBtn = Instance.new("TextButton", content)
execBtn.Name = "ExecBtn"
execBtn.Size = UDim2.new(1, 0, 0, 48)
execBtn.Position = UDim2.new(0, 0, 1, -52)
execBtn.BackgroundColor3 = COLORS.surface2
execBtn.BorderSizePixel = 0
execBtn.Text = ""
execBtn.Active = false
execBtn.ZIndex = 12
corner(execBtn, 10)

local execBtnLbl = Instance.new("TextLabel", execBtn)
execBtnLbl.Size = UDim2.new(1, -20, 1, 0)
execBtnLbl.Position = UDim2.new(0, 10, 0, 0)
execBtnLbl.BackgroundTransparency = 1
execBtnLbl.Text = "⚡  Chọn đảo rồi bấm Reset Teleport"
execBtnLbl.TextSize = 15
execBtnLbl.Font = Enum.Font.GothamBold
execBtnLbl.TextColor3 = COLORS.textDim
execBtnLbl.TextXAlignment = Enum.TextXAlignment.Center
execBtnLbl.ZIndex = 13

execBtn.MouseEnter:Connect(function()
    if RT.selectedIsland then
        tw(execBtn, {BackgroundColor3 = COLORS.accentHover}, 0.15)
    end
end)
execBtn.MouseLeave:Connect(function()
    if RT.selectedIsland then
        tw(execBtn, {BackgroundColor3 = COLORS.accent}, 0.15)
    end
end)

-- ── PROGRESS BAR ─────────────────────────────────────────────────────────────
local progressBG = Instance.new("Frame", window)
progressBG.Name = "ProgressBG"
progressBG.Size = UDim2.new(1, -24, 0, 5)
progressBG.Position = UDim2.new(0, 12, 1, -14)
progressBG.BackgroundColor3 = COLORS.surface3
progressBG.BorderSizePixel = 0
progressBG.Visible = false
progressBG.ZIndex = 14
corner(progressBG, 3)

local progressFill = Instance.new("Frame", progressBG)
progressFill.Name = "Fill"
progressFill.Size = UDim2.new(0, 0, 1, 0)
progressFill.BackgroundColor3 = COLORS.accent
progressFill.BorderSizePixel = 0
progressFill.ZIndex = 15
corner(progressFill, 3)

-- Status label (shows progress text)
local statusLabel = Instance.new("TextLabel", window)
statusLabel.Name = "Status"
statusLabel.Size = UDim2.new(1, -24, 0, 22)
statusLabel.Position = UDim2.new(0, 12, 1, -38)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = ""
statusLabel.TextSize = 12
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextColor3 = COLORS.textSub
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Visible = false
statusLabel.ZIndex = 14

-- ── EXECUTE BUTTON LOGIC ─────────────────────────────────────────────────────
execBtn.MouseButton1Click:Connect(function()
    if not RT.selectedIsland then return end
    if RT.isBusy then return end

    local island = RT.selectedIsland

    -- Disable button while running
    execBtn.Active = false
    tw(execBtn, {BackgroundColor3 = COLORS.surface3}, 0.2)
    execBtnLbl.Text = "⏳  Đang thực hiện..."
    execBtnLbl.TextColor3 = COLORS.textSub

    -- Show progress
    progressBG.Visible  = true
    statusLabel.Visible = true

    RT.execute(island,
        -- onProgress
        function(msg, pct)
            statusLabel.Text = msg
            tw(progressFill, {Size = UDim2.new(pct, 0, 1, 0)}, 0.3)
        end,
        -- onDone
        function(success, isl)
            if success then
                statusLabel.Text    = "✅  Đã teleport đến " .. isl.name .. " thành công!"
                statusLabel.TextColor3 = COLORS.success
                progressFill.BackgroundColor3 = COLORS.success
                tw(progressFill, {Size = UDim2.new(1, 0, 1, 0)}, 0.3)
                execBtnLbl.Text     = "✅  Thành công  –  " .. isl.name
                execBtnLbl.TextColor3 = COLORS.success
                tw(execBtn, {BackgroundColor3 = COLORS.success}, 0.2)
            else
                statusLabel.Text    = "⚠️  Bypass trực tiếp có thể bị giới hạn bởi server"
                statusLabel.TextColor3 = COLORS.warning
                progressFill.BackgroundColor3 = COLORS.warning
                execBtnLbl.Text     = "⚠️  Thử lại?"
                execBtnLbl.TextColor3 = COLORS.warning
                tw(execBtn, {BackgroundColor3 = COLORS.warning}, 0.2)
            end

            -- Re-enable after 3s
            task.wait(3)
            tw(execBtn, {BackgroundColor3 = COLORS.accent}, 0.3)
            execBtnLbl.Text      = "⚡  Reset Teleport  →  " .. isl.name
            execBtnLbl.TextColor3 = COLORS.text
            execBtn.Active       = true
            statusLabel.TextColor3 = COLORS.textSub
            progressFill.BackgroundColor3 = COLORS.accent
        end
    )
end)

-- ── DIVIDER ───────────────────────────────────────────────────────────────────
local divider = Instance.new("Frame", content)
divider.Size = UDim2.new(1, 0, 0, 1)
divider.Position = UDim2.new(0, 0, 0, 90)
divider.BackgroundColor3 = COLORS.divider
divider.BorderSizePixel = 0
divider.ZIndex = 11

-- ── OPEN ANIMATION ───────────────────────────────────────────────────────────
window.Size = UDim2.new(0, WIN_W, 0, 0)
window.Position = UDim2.new(0.5, -WIN_W/2, 0.5, 0)
tw(window, {
    Size     = UDim2.new(0, WIN_W, 0, WIN_H),
    Position = UDim2.new(0.5, -WIN_W/2, 0.5, -WIN_H/2),
}, 0.45, Enum.EasingStyle.Back)
task.wait(0.1)
tw(windowShadow, {BackgroundTransparency = 0.7}, 0.3)

-- ── INITIAL LOAD ─────────────────────────────────────────────────────────────
UI.refreshList(0)

print("═══════════════════════════════════════════════════")
print("  🏝️  Reset Teleport v1.0 - Blox Fruit")
print("  ✓  " .. #ISLANDS .. " đảo đã được load")
print("  ✓  UI Fluent Design đã mở")
print("  ✓  Chọn đảo → Bấm Reset Teleport")
print("═══════════════════════════════════════════════════")
