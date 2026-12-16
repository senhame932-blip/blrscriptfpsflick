-- BLR FPS Flick — Full Code + Minimize + AutoShoot + Shahed
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local pg = player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui", 10)
if not pg then return end

-- ===== КОНФИГ =====
local CONFIG = {
    AimSmooth = 0.25,
    AimDist = 500,
    AimFOV = 90,
    AimPart = "Head",
    ShahedCount = 10,
}
local state = {
    Aimbot = false,
    AutoShoot = false,
    Shahed = false,
}

-- ===== GUI =====
local sg = Instance.new("ScreenGui")
sg.Name = "BLRGui"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.DisplayOrder = 2147483647
pcall(function() sg.Parent = CoreGui end)
if not sg.Parent then sg.Parent = pg end

-- Главное окно
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 360, 0, 420)
main.Position = UDim2.new(0.5, -180, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = sg
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)

local topBar = Instance.new("Frame", main)
topBar.Size = UDim2.new(1, 0, 0, 38)
topBar.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
topBar.BorderSizePixel = 0
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 10)
local fixTop = Instance.new("Frame", topBar)
fixTop.Size = UDim2.new(1, 0, 0, 19)
fixTop.Position = UDim2.new(0, 0, 1, -19)
fixTop.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
fixTop.BorderSizePixel = 0

local title = Instance.new("TextLabel", topBar)
title.Size = UDim2.new(1, -80, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Text = "BLR | Flick"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left

-- Кнопка свернуть
local minimizeBtn = Instance.new("TextButton", topBar)
minimizeBtn.Size = UDim2.new(0, 26, 0, 26)
minimizeBtn.Position = UDim2.new(1, -60, 0, 6)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
minimizeBtn.Text = "—"
minimizeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.TextSize = 14
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 5)

-- Кнопка закрыть
local closeBtn = Instance.new("TextButton", topBar)
closeBtn.Size = UDim2.new(0, 26, 0, 26)
closeBtn.Position = UDim2.new(1, -30, 0, 6)
closeBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 5)
closeBtn.MouseButton1Click:Connect(function() main.Visible = false end)

-- Плавающая кнопка (появляется при сворачивании)
local miniBtn = Instance.new("TextButton", sg)
miniBtn.Size = UDim2.new(0, 52, 0, 52)
miniBtn.Position = UDim2.new(0, 24, 0, 120)
miniBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
miniBtn.Text = "BLR"
miniBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
miniBtn.Font = Enum.Font.GothamBold
miniBtn.TextSize = 12
miniBtn.Visible = false
miniBtn.Active = true
miniBtn.Draggable = true
Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(1, 0)
local miniStroke = Instance.new("UIStroke", miniBtn)
miniStroke.Color = Color3.fromRGB(80, 80, 110)
miniStroke.Thickness = 1.5

local minimized = false
local function setMinimized(v)
    minimized = v
    main.Visible = not v
    miniBtn.Visible = v
end
minimizeBtn.MouseButton1Click:Connect(function() setMinimized(true) end)
miniBtn.MouseButton1Click:Connect(function() setMinimized(false) end)

-- Вкладки
local tabBar = Instance.new("Frame", main)
tabBar.Size = UDim2.new(0, 100, 1, -38)
tabBar.Position = UDim2.new(0, 0, 0, 38)
tabBar.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
tabBar.BorderSizePixel = 0

local tabList = Instance.new("UIListLayout", tabBar)
tabList.SortOrder = Enum.SortOrder.LayoutOrder
tabList.Padding = UDim.new(0, 4)
tabList.HorizontalAlignment = Enum.HorizontalAlignment.Center

local tabPad = Instance.new("UIPadding", tabBar)
tabPad.PaddingTop = UDim.new(0, 8)

local pages = {}
local function createPage(name, order)
    local btn = Instance.new("TextButton", tabBar)
    btn.Size = UDim2.new(0, 86, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(170, 170, 185)
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 12
    btn.LayoutOrder = order
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

    local page = Instance.new("Frame", main)
    page.Size = UDim2.new(1, -112, 1, -50)
    page.Position = UDim2.new(0, 104, 0, 42)
    page.BackgroundTransparency = 1
    page.Visible = false
    local list = Instance.new("UIListLayout", page)
    list.SortOrder = Enum.SortOrder.LayoutOrder
    list.Padding = UDim.new(0, 6)
    pages[name] = page

    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(pages) do p.Visible = false end
        page.Visible = true
    end)
    return page, btn
end

local pageFight, _ = createPage("Fight", 1)
local pageVis, _ = createPage("Visuals", 2)
pages["Fight"].Visible = true

local function makeToggle(parent, text, order, callback)
    local row = Instance.new("Frame", parent)
    row.Size = UDim2.new(1, -8, 0, 36)
    row.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
    row.BorderSizePixel = 0
    row.LayoutOrder = order
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -50, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(220, 220, 225)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local tBg = Instance.new("Frame", row)
    tBg.Size = UDim2.new(0, 32, 0, 16)
    tBg.Position = UDim2.new(1, -42, 0.5, -8)
    tBg.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    tBg.BorderSizePixel = 0
    Instance.new("UICorner", tBg).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame", tBg)
    knob.Size = UDim2.new(0, 12, 0, 12)
    knob.Position = UDim2.new(0, 2, 0.5, -6)
    knob.BackgroundColor3 = Color3.fromRGB(180, 180, 200)
    knob.BorderSizePixel = 0
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local btn = Instance.new("TextButton", row)
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""

    local isOn = false
    btn.MouseButton1Click:Connect(function()
        isOn = not isOn
        TweenService:Create(tBg, TweenInfo.new(0.2), {
            BackgroundColor3 = isOn and Color3.fromRGB(80, 180, 100) or Color3.fromRGB(50, 50, 65)
        }):Play()
        TweenService:Create(knob, TweenInfo.new(0.2), {
            Position = isOn and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
        }):Play()
        if callback then callback(isOn) end
    end)
end

-- ===== НАПОЛНЕНИЕ =====
makeToggle(pageFight, "Aimbot", 1, function(on) state.Aimbot = on end)
makeToggle(pageFight, "AutoShoot", 2, function(on) state.AutoShoot = on end)
makeToggle(pageVis, "Shahed (10 в небе)", 1, function(on) state.Shahed = on end)

-- ===== ЛОГИКА =====
local function isAlive(c)
    return c and c:FindFirstChild("Humanoid") and c.Humanoid.Health > 0
end

local function getBestPart(char)
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") and part.Name:lower():find("head") then return part end
    end
    return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChildWhichIsA("BasePart")
end

local currentTarget = nil
RunService.RenderStepped:Connect(function()
    if not (state.Aimbot or state.AutoShoot) then return end
    local origin = camera.CFrame.Position
    local look = camera.CFrame.LookVector
    local best, score = nil, math.huge

    if currentTarget and isAlive(currentTarget.Character) then
        local p = getBestPart(currentTarget.Character)
        if p then
            local vec = p.Position - origin
            local dist = vec.Magnitude
            local angle = math.deg(math.acos(math.clamp(look:Dot(vec.Unit), -1, 1)))
            if dist <= CONFIG.AimDist and angle <= CONFIG.AimFOV then
                best = p
            end
        end
    end

    if not best then
        for _, o in ipairs(Players:GetPlayers()) do
            if o ~= player and isAlive(o.Character) then
                local p = getBestPart(o.Character)
                if p then
                    local vec = p.Position - origin
                    local dist = vec.Magnitude
                    local angle = math.deg(math.acos(math.clamp(look:Dot(vec.Unit), -1, 1)))
                    if dist <= CONFIG.AimDist and angle <= CONFIG.AimFOV and dist < score then
                        best = p
                        currentTarget = o
                        score = dist
                    end
                end
            end
        end
    end

    if best then
        if state.Aimbot then
            local cf = camera.CFrame
            camera.CFrame = cf:Lerp(CFrame.lookAt(cf.Position, best.Position), CONFIG.AimSmooth)
        end
        if state.AutoShoot then
            pcall(function() VirtualUser:ClickButton1(Vector2.new(0, 0), camera.CFrame) end)
        end
    end
end)

-- ===== SHAHED =====
local shahedModels = {}
local function createShaheds()
    if #shahedModels > 0 then return end
    for i = 1, CONFIG.ShahedCount do
        local model = Instance.new("Model")
        model.Name = "BLR_Shahed_" .. i
        local body = Instance.new("Part")
        body.Name = "Body"
        body.Size = Vector3.new(2, 0.5, 5)
        body.Anchored = true
        body.CanCollide = false
        body.Material = Enum.Material.Neon
        body.Color = Color3.fromRGB(150, 150, 160)
        body.Parent = model

        local wing = Instance.new("Part")
        wing.Name = "Wing"
        wing.Size = Vector3.new(8, 0.2, 1.2)
        wing.Anchored = true
        wing.CanCollide = false
        wing.Material = Enum.Material.Neon
        wing.Color = Color3.fromRGB(100, 100, 110)
        wing.Parent = model
        wing.CFrame = body.CFrame * CFrame.new(0, 0, 1)

        local glow = Instance.new("Highlight", model)
        glow.FillColor = Color3.fromRGB(255, 50, 50)
        glow.OutlineColor = Color3.fromRGB(255, 0, 0)
        glow.FillTransparency = 0.6

        model.PrimaryPart = body
        model.Parent = workspace
        table.insert(shahedModels, model)
    end
end

local function removeShaheds()
    for _, m in ipairs(shahedModels) do m:Destroy() end
    shahedModels = {}
end

RunService.RenderStepped:Connect(function()
    if state.Shahed and #shahedModels == 0 then
        createShaheds()
    elseif not state.Shahed and #shahedModels > 0 then
        removeShaheds()
    end

    if state.Shahed then
        local t = tick()
        for i, model in ipairs(shahedModels) do
            local body = model:FindFirstChild("Body")
            local wing = model:FindFirstChild("Wing")
            if body then
                local offset = i * 15
                local x = math.sin(t * 0.5 + offset) * 80
                local z = math.cos(t * 0.3 + offset) * 80
                local y = 150 + math.sin(t * 0.7 + offset) * 10
                local cf = CFrame.new(x, y, z) * CFrame.Angles(math.rad(90), math.rad(180), 0)
                body.CFrame = cf
                if wing then wing.CFrame = cf * CFrame.new(0, 0, 1) end
            end
        end
    end
end)
