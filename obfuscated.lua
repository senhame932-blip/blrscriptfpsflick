-- BLR FPS Flick — Full Code (TP Sheriff Gun Fix + All Features)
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
    AimSmooth = 0.25, AimDist = 500, AimFOV = 90, AimPart = "Head",
    ShahedCount = 10, ShahedHeight = 60,
    AimMode = "Always",
    TPSearchRadius = 500,
}
local state = {
    Aimbot = false, AutoShoot = false,
    Glass = false, Sky = false, Bright = false,
    Glow = false, Tracers = false, Ghosts = false,
    ESPBox = false, ESPName = false, ESPDot = false, ESPSkeleton = false,
    FOV = false, Shahed = false,
}

-- ===== GUI =====
local sg = Instance.new("ScreenGui")
sg.Name = "BLRGui"; sg.ResetOnSpawn = false; sg.IgnoreGuiInset = true; sg.DisplayOrder = 2147483647
pcall(function() sg.Parent = CoreGui end)
if not sg.Parent then sg.Parent = pg end

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 380, 0, 480); main.Position = UDim2.new(0.5, -190, 0.5, -240)
main.BackgroundColor3 = Color3.fromRGB(16, 16, 20); main.BorderSizePixel = 0; main.Active = true; main.Draggable = true; main.Parent = sg
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)

local topBar = Instance.new("Frame", main)
topBar.Size = UDim2.new(1, 0, 0, 38); topBar.BackgroundColor3 = Color3.fromRGB(22, 22, 28); topBar.BorderSizePixel = 0
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 10)
local fixTop = Instance.new("Frame", topBar); fixTop.Size = UDim2.new(1, 0, 0, 19); fixTop.Position = UDim2.new(0, 0, 1, -19); fixTop.BackgroundColor3 = Color3.fromRGB(22, 22, 28); fixTop.BorderSizePixel = 0

local title = Instance.new("TextLabel", topBar)
title.Size = UDim2.new(1, -80, 1, 0); title.Position = UDim2.new(0, 14, 0, 0); title.BackgroundTransparency = 1
title.Text = "BLR | Flick"; title.TextColor3 = Color3.fromRGB(255, 255, 255); title.Font = Enum.Font.GothamBold; title.TextSize = 14; title.TextXAlignment = Enum.TextXAlignment.Left

local minimizeBtn = Instance.new("TextButton", topBar)
minimizeBtn.Size = UDim2.new(0, 26, 0, 26); minimizeBtn.Position = UDim2.new(1, -60, 0, 6)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45); minimizeBtn.Text = "—"; minimizeBtn.TextColor3 = Color3.fromRGB(200, 200, 200); minimizeBtn.Font = Enum.Font.GothamBold; minimizeBtn.TextSize = 14
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 5)

local closeBtn = Instance.new("TextButton", topBar)
closeBtn.Size = UDim2.new(0, 26, 0, 26); closeBtn.Position = UDim2.new(1, -30, 0, 6)
closeBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45); closeBtn.Text = "X"; closeBtn.TextColor3 = Color3.fromRGB(200, 200, 200); closeBtn.Font = Enum.Font.GothamBold; closeBtn.TextSize = 12
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 5)
closeBtn.MouseButton1Click:Connect(function() main.Visible = false end)

local miniBtn = Instance.new("TextButton", sg)
miniBtn.Size = UDim2.new(0, 52, 0, 52); miniBtn.Position = UDim2.new(0, 24, 0, 120)
miniBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 28); miniBtn.Text = "BLR"; miniBtn.TextColor3 = Color3.fromRGB(255, 255, 255); miniBtn.Font = Enum.Font.GothamBold; miniBtn.TextSize = 12
miniBtn.Visible = false; miniBtn.Active = true; miniBtn.Draggable = true
Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(1, 0)
local miniStroke = Instance.new("UIStroke", miniBtn); miniStroke.Color = Color3.fromRGB(80, 80, 110); miniStroke.Thickness = 1.5

local minimized = false
local function setMinimized(v) minimized = v; main.Visible = not v; miniBtn.Visible = v end
minimizeBtn.MouseButton1Click:Connect(function() setMinimized(true) end)
miniBtn.MouseButton1Click:Connect(function() setMinimized(false) end)

local tabBar = Instance.new("Frame", main)
tabBar.Size = UDim2.new(0, 100, 1, -38); tabBar.Position = UDim2.new(0, 0, 0, 38); tabBar.BackgroundColor3 = Color3.fromRGB(18, 18, 24); tabBar.BorderSizePixel = 0
local tabList = Instance.new("UIListLayout", tabBar); tabList.SortOrder = Enum.SortOrder.LayoutOrder; tabList.Padding = UDim.new(0, 4); tabList.HorizontalAlignment = Enum.HorizontalAlignment.Center
local tabPad = Instance.new("UIPadding", tabBar); tabPad.PaddingTop = UDim.new(0, 8)

local pages = {}
local function createPage(name, order)
    local btn = Instance.new("TextButton", tabBar)
    btn.Size = UDim2.new(0, 86, 0, 32); btn.BackgroundColor3 = Color3.fromRGB(28, 28, 38); btn.Text = name
    btn.TextColor3 = Color3.fromRGB(170, 170, 185); btn.Font = Enum.Font.GothamMedium; btn.TextSize = 12; btn.LayoutOrder = order
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    local page = Instance.new("Frame", main)
    page.Size = UDim2.new(1, -112, 1, -50); page.Position = UDim2.new(0, 104, 0, 42); page.BackgroundTransparency = 1; page.Visible = false
    local list = Instance.new("UIListLayout", page); list.SortOrder = Enum.SortOrder.LayoutOrder; list.Padding = UDim.new(0, 6)
    pages[name] = page
    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(pages) do p.Visible = false end
        page.Visible = true
    end)
    return page, btn
end

local pageFight, _ = createPage("Fight", 1)
local pageVis, _ = createPage("Visuals", 2)
local pageMove, _ = createPage("Movement", 3)
pages["Fight"].Visible = true

local function makeToggle(parent, text, order, callback)
    local row = Instance.new("Frame", parent)
    row.Size = UDim2.new(1, -8, 0, 34); row.BackgroundColor3 = Color3.fromRGB(24, 24, 32); row.BorderSizePixel = 0; row.LayoutOrder = order
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -50, 1, 0); lbl.Position = UDim2.new(0, 10, 0, 0); lbl.Text = text; lbl.TextColor3 = Color3.fromRGB(220, 220, 225)
    lbl.BackgroundTransparency = 1; lbl.Font = Enum.Font.Gotham; lbl.TextSize = 12; lbl.TextXAlignment = Enum.TextXAlignment.Left
    local tBg = Instance.new("Frame", row)
    tBg.Size = UDim2.new(0, 32, 0, 16); tBg.Position = UDim2.new(1, -42, 0.5, -8); tBg.BackgroundColor3 = Color3.fromRGB(50, 50, 65); tBg.BorderSizePixel = 0
    Instance.new("UICorner", tBg).CornerRadius = UDim.new(1, 0)
    local knob = Instance.new("Frame", tBg)
    knob.Size = UDim2.new(0, 12, 0, 12); knob.Position = UDim2.new(0, 2, 0.5, -6); knob.BackgroundColor3 = Color3.fromRGB(180, 180, 200); knob.BorderSizePixel = 0
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    local btn = Instance.new("TextButton", row)
    btn.Size = UDim2.new(1, 0, 1, 0); btn.BackgroundTransparency = 1; btn.Text = ""
    local isOn = false
    btn.MouseButton1Click:Connect(function()
        isOn = not isOn
        TweenService:Create(tBg, TweenInfo.new(0.2), { BackgroundColor3 = isOn and Color3.fromRGB(80, 180, 100) or Color3.fromRGB(50, 50, 65) }):Play()
        TweenService:Create(knob, TweenInfo.new(0.2), { Position = isOn and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6) }):Play()
        if callback then callback(isOn) end
    end)
end

-- ===== НАПОЛНЕНИЕ FIGHT =====
makeToggle(pageFight, "Aimbot", 1, function(on) state.Aimbot = on end)
makeToggle(pageFight, "AutoShoot", 2, function(on) state.AutoShoot = on end)

-- Aimbot Mode
local modeFrame = Instance.new("Frame", pageFight)
modeFrame.Size = UDim2.new(1, -8, 0, 80); modeFrame.BackgroundColor3 = Color3.fromRGB(24, 24, 32); modeFrame.BorderSizePixel = 0; modeFrame.LayoutOrder = 3
Instance.new("UICorner", modeFrame).CornerRadius = UDim.new(0, 6)

local modeTitle = Instance.new("TextLabel", modeFrame)
modeTitle.Size = UDim2.new(1, -20, 0, 18); modeTitle.Position = UDim2.new(0, 10, 0, 4)
modeTitle.BackgroundTransparency = 1; modeTitle.Text = "Aimbot Mode"; modeTitle.TextColor3 = Color3.fromRGB(220, 220, 225); modeTitle.Font = Enum.Font.Gotham; modeTitle.TextSize = 12; modeTitle.TextXAlignment = Enum.TextXAlignment.Left

local btnAlways = Instance.new("TextButton", modeFrame)
btnAlways.Size = UDim2.new(0.5, -14, 0, 24); btnAlways.Position = UDim2.new(0, 10, 0, 28)
btnAlways.BackgroundColor3 = Color3.fromRGB(80, 180, 100); btnAlways.Text = "Always"; btnAlways.TextColor3 = Color3.fromRGB(255, 255, 255); btnAlways.Font = Enum.Font.GothamMedium; btnAlways.TextSize = 11
Instance.new("UICorner", btnAlways).CornerRadius = UDim.new(0, 4)

local btnVisible = Instance.new("TextButton", modeFrame)
btnVisible.Size = UDim2.new(0.5, -14, 0, 24); btnVisible.Position = UDim2.new(0.5, 4, 0, 28)
btnVisible.BackgroundColor3 = Color3.fromRGB(50, 50, 65); btnVisible.Text = "Visible"; btnVisible.TextColor3 = Color3.fromRGB(255, 255, 255); btnVisible.Font = Enum.Font.GothamMedium; btnVisible.TextSize = 11
Instance.new("UICorner", btnVisible).CornerRadius = UDim.new(0, 4)

local function updateModeButtons()
    if CONFIG.AimMode == "Always" then
        btnAlways.BackgroundColor3 = Color3.fromRGB(80, 180, 100)
        btnVisible.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    else
        btnAlways.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
        btnVisible.BackgroundColor3 = Color3.fromRGB(80, 180, 100)
    end
end

btnAlways.MouseButton1Click:Connect(function() CONFIG.AimMode = "Always"; updateModeButtons() end)
btnVisible.MouseButton1Click:Connect(function() CONFIG.AimMode = "Visible"; updateModeButtons() end)

-- ===== НАПОЛНЕНИЕ VISUALS =====
makeToggle(pageVis, "Glass Arms", 1, function(on) state.Glass = on end)
makeToggle(pageVis, "Skybox", 2, function(on) state.Sky = on end)
makeToggle(pageVis, "Fullbright", 3, function(on) state.Bright = on end)
makeToggle(pageVis, "Player Glow", 4, function(on) state.Glow = on end)
makeToggle(pageVis, "Tracers", 5, function(on) state.Tracers = on end)
makeToggle(pageVis, "Ghosts", 6, function(on) state.Ghosts = on end)
makeToggle(pageVis, "Box ESP", 7, function(on) state.ESPBox = on end)
makeToggle(pageVis, "Name ESP", 8, function(on) state.ESPName = on end)
makeToggle(pageVis, "Head Dot", 9, function(on) state.ESPDot = on end)
makeToggle(pageVis, "Skeleton", 10, function(on) state.ESPSkeleton = on end)
makeToggle(pageVis, "FOV Circle", 11, function(on) state.FOV = on end)
makeToggle(pageVis, "Shahed (10 в небе)", 12, function(on) state.Shahed = on end)

-- ===== КНОПКА TP TO SHERIFF GUN (ИСПРАВЛЕНО) =====
local tpBtn = Instance.new("TextButton", pageMove)
tpBtn.Size = UDim2.new(1, -8, 0, 36); tpBtn.BackgroundColor3 = Color3.fromRGB(180, 80, 80)
tpBtn.Text = "TP to Sheriff Gun"; tpBtn.TextColor3 = Color3.fromRGB(255, 255, 255); tpBtn.Font = Enum.Font.GothamMedium; tpBtn.TextSize = 12
tpBtn.LayoutOrder = 1
Instance.new("UICorner", tpBtn).CornerRadius = UDim.new(0, 6)

local function teleportToSheriffGun()
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local savedCF = hrp.CFrame
    local origin = savedCF.Position
    local bestGun, bestDist = nil, math.huge

    local aliveChars = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr.Character then aliveChars[plr.Character] = true end
    end

    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") or obj:IsA("Tool") then
            local n = obj.Name:lower()
            if n:find("gun") or n:find("pistol") or n:find("revolver") or n:find("rifle") or n:find("shotgun") then
                local isHeld = false
                local parent = obj.Parent
                while parent do
                    if aliveChars[parent] then isHeld = true; break end
                    if parent:IsA("Tool") and parent.Parent and aliveChars[parent.Parent] then isHeld = true; break end
                    parent = parent.Parent
                end
                if not isHeld then
                    local pos
                    if obj:IsA("BasePart") then pos = obj.Position
                    elseif obj:IsA("Tool") and obj:FindFirstChildWhichIsA("BasePart") then pos = obj:FindFirstChildWhichIsA("BasePart").Position end
                    if pos then
                        local dist = (pos - origin).Magnitude
                        if dist <= CONFIG.TPSearchRadius and dist < bestDist then
                            bestGun = pos; bestDist = dist
                        end
                    end
                end
            end
        end
    end

    if not bestGun then return end

    hrp.CFrame = CFrame.new(bestGun + Vector3.new(0, 5, 0))
    task.wait(0.3)
    hrp.CFrame = savedCF
end

tpBtn.MouseButton1Click:Connect(function() teleportToSheriffGun() end)

-- ===== ЛОГИКА =====
local function isAlive(c) return c and c:FindFirstChild("Humanoid") and c.Humanoid.Health > 0 end
local function getBestPart(char)
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") and part.Name:lower():find("head") then return part end
    end
    return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChildWhichIsA("BasePart")
end

local function isVisible(targetPart)
    local origin = camera.CFrame.Position
    local direction = targetPart.Position - origin
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {player.Character, targetPart.Parent, camera}
    local result = workspace:Raycast(origin, direction, params)
    return result == nil or result.Instance == targetPart
end

local currentTarget = nil
RunService.RenderStepped:Connect(function()
    if not (state.Aimbot or state.AutoShoot) then return end
    local origin = camera.CFrame.Position; local look = camera.CFrame.LookVector
    local best, score = nil, math.huge

    if currentTarget and isAlive(currentTarget.Character) then
        local p = getBestPart(currentTarget.Character)
        if p then
            local vec = p.Position - origin; local dist = vec.Magnitude
            local angle = math.deg(math.acos(math.clamp(look:Dot(vec.Unit), -1, 1)))
            local okVis = (CONFIG.AimMode == "Always") or isVisible(p)
            if dist <= CONFIG.AimDist and angle <= CONFIG.AimFOV and okVis then best = p end
        end
    end

    if not best then
        for _, o in ipairs(Players:GetPlayers()) do
            if o ~= player and isAlive(o.Character) then
                local p = getBestPart(o.Character)
                if p then
                    local vec = p.Position - origin; local dist = vec.Magnitude
                    local angle = math.deg(math.acos(math.clamp(look:Dot(vec.Unit), -1, 1)))
                    local okVis = (CONFIG.AimMode == "Always") or isVisible(p)
                    if dist <= CONFIG.AimDist and angle <= CONFIG.AimFOV and okVis and dist < score then
                        best = p; currentTarget = o; score = dist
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
        if state.AutoShoot then pcall(function() VirtualUser:ClickButton1(Vector2.new(0, 0), camera.CFrame) end) end
    end
end)

-- GLASS ARMS
local armNames = { "LeftHand","RightHand","LeftLowerArm","RightLowerArm","LeftUpperArm","RightUpperArm" }
RunService.RenderStepped:Connect(function()
    if not state.Glass then return end
    local c = player.Character; if not c then return end
    for _, n in ipairs(armNames) do
        local p = c:FindFirstChild(n); if p and p:IsA("BasePart") then p.LocalTransparencyModifier = 0.7 end
    end
end)

-- GLOW
RunService.RenderStepped:Connect(function()
    for _, o in ipairs(Players:GetPlayers()) do
        if o ~= player and isAlive(o.Character) then
            if state.Glow then
                if not o.Character:FindFirstChild("BLRGlow") then
                    local h = Instance.new("Highlight", o.Character); h.Name = "BLRGlow"
                    h.FillColor = Color3.fromRGB(255, 50, 50); h.FillTransparency = 0.5; h.OutlineColor = Color3.fromRGB(255,255,255)
                end
            else
                local h = o.Character:FindFirstChild("BLRGlow"); if h then h:Destroy() end
            end
        end
    end
end)

-- GHOSTS
local ghosts = {}
RunService.RenderStepped:Connect(function()
    for _, o in ipairs(Players:GetPlayers()) do
        if o ~= player and isAlive(o.Character) and o.Character:FindFirstChild("Head") then
            if state.Ghosts then
                if not ghosts[o] then
                    local p = Instance.new("Part"); p.Size = Vector3.new(1, 2, 1); p.Transparency = 0.5
                    p.Color = Color3.fromRGB(200, 220, 255); p.Material = Enum.Material.Neon
                    p.CanCollide = false; p.Anchored = true; p.Parent = workspace
                    ghosts[o] = p
                end
                ghosts[o].CFrame = CFrame.new(o.Character.Head.Position + Vector3.new(0, 3.5, 0)) * CFrame.Angles(0, tick() * 1.5, 0)
            elseif ghosts[o] then ghosts[o]:Destroy(); ghosts[o] = nil end
        elseif ghosts[o] then ghosts[o]:Destroy(); ghosts[o] = nil end
    end
end)

-- TRACERS
local beams = {}
RunService.RenderStepped:Connect(function()
    for _, o in ipairs(Players:GetPlayers()) do
        if o ~= player and isAlive(o.Character) and o.Character:FindFirstChild("Head") then
            if state.Tracers then
                if not beams[o] then
                    local a = Instance.new("Attachment", camera)
                    local b = Instance.new("Attachment", o.Character.Head)
                    local bm = Instance.new("Beam", camera)
                    bm.Attachment0 = a; bm.Attachment1 = b; bm.Width0 = 0.1; bm.Width1 = 0.1
                    bm.Color = ColorSequence.new(Color3.fromRGB(255,50,50)); bm.FaceCamera = true
                    beams[o] = {bm, a, b}
                end
            elseif beams[o] then
                for _, ob in ipairs(beams[o]) do ob:Destroy() end
                beams[o] = nil
            end
        elseif beams[o] then
            for _, ob in ipairs(beams[o]) do ob:Destroy() end
            beams[o] = nil
        end
    end
end)

-- ESP + FOV
local drawings = {}
local hasDrawing = pcall(function() return Drawing.new("Circle") end)
if hasDrawing then
    local function clearDraw(char)
        if drawings[char] then for _, d in pairs(drawings[char]) do pcall(function() d:Remove() end) end; drawings[char] = nil end
    end
    RunService.RenderStepped:Connect(function()
        for _, o in ipairs(Players:GetPlayers()) do
            if o ~= player and isAlive(o.Character) then
                local char = o.Character
                local head = getBestPart(char)
                local hrp = char:FindFirstChild("HumanoidRootPart") or head
                if (not state.ESPBox and not state.ESPName and not state.ESPDot and not state.ESPSkeleton) and drawings[char] then clearDraw(char) end
                if head and hrp then
                    local headPos, onScreen = camera:WorldToViewportPoint(head.Position + Vector3.new(0,0.5,0))
                    local rootPos = camera:WorldToViewportPoint(hrp.Position - Vector3.new(0,3,0))
                    if onScreen then
                        if not drawings[char] then drawings[char] = {} end
                        if state.ESPBox then
                            if not drawings[char].Box then
                                drawings[char].Box = Drawing.new("Square"); drawings[char].Box.Thickness = 1; drawings[char].Box.Color = Color3.fromRGB(255,50,50); drawings[char].Box.Filled = false
                            end
                            local h = math.abs(headPos.Y - rootPos.Y) + 10; local w = h * 0.6
                            drawings[char].Box.Size = Vector2.new(w, h); drawings[char].Box.Position = Vector2.new(headPos.X - w/2, headPos.Y - (h*0.1)); drawings[char].Box.Visible = true
                        elseif drawings[char].Box then drawings[char].Box.Visible = false end
                        if state.ESPName then
                            if not drawings[char].Name then
                                drawings[char].Name = Drawing.new("Text"); drawings[char].Name.Size = 14; drawings[char].Name.Center = true; drawings[char].Name.Outline = true; drawings[char].Name.Color = Color3.fromRGB(255,255,255); drawings[char].Name.Font = 2
                            end
                            drawings[char].Name.Text = o.Name; drawings[char].Name.Position = Vector2.new(headPos.X, headPos.Y - 20); drawings[char].Name.Visible = true
                        elseif drawings[char].Name then drawings[char].Name.Visible = false end
                        if state.ESPDot then
                            if not drawings[char].Dot then
                                drawings[char].Dot = Drawing.new("Circle"); drawings[char].Dot.Thickness = 2; drawings[char].Dot.Radius = 4; drawings[char].Dot.Filled = true; drawings[char].Dot.Color = Color3.fromRGB(255,50,50)
                            end
                            drawings[char].Dot.Position = Vector2.new(headPos.X, headPos.Y); drawings[char].Dot.Visible = true
                        elseif drawings[char].Dot then drawings[char].Dot.Visible = false end
                        if state.ESPSkeleton then
                            if not drawings[char].Line then
                                drawings[char].Line = Drawing.new("Line"); drawings[char].Line.Thickness = 1; drawings[char].Line.Color = Color3.fromRGB(255,255,255)
                            end
                            drawings[char].Line.From = Vector2.new(headPos.X, headPos.Y); drawings[char].Line.To = Vector2.new(rootPos.X, rootPos.Y); drawings[char].Line.Visible = true
                        elseif drawings[char].Line then drawings[char].Line.Visible = false end
                    else clearDraw(char) end
                end
            else clearDraw(o.Character) end
        end
    end)
    local fovCircle = Drawing.new("Circle")
    fovCircle.Thickness = 1; fovCircle.Radius = CONFIG.AimFOV; fovCircle.Filled = false
    fovCircle.Color = Color3.fromRGB(255, 255, 255); fovCircle.Visible = false
    RunService.RenderStepped:Connect(function()
        fovCircle.Visible = state.FOV
        if state.FOV then fovCircle.Position = camera.ViewportSize / 2 end
    end)
end

-- SKYBOX + FULLBRIGHT
local origSky = Lighting:FindFirstChildOfClass("Sky")
spawn(function()
    while task.wait(0.5) do
        if state.Sky and not Lighting:FindFirstChild("BLRSky") then
            local sky = Instance.new("Sky"); sky.Name = "BLRSky"
            sky.SkyboxBk = "rbxassetid://159454299"; sky.SkyboxDn = "rbxassetid://159454296"
            sky.SkyboxFt = "rbxassetid://159454293"; sky.SkyboxLf = "rbxassetid://159454286"
            sky.SkyboxRt = "rbxassetid://159454300"; sky.SkyboxUp = "rbxassetid://159454288"
            sky.Parent = Lighting
        elseif not state.Sky and Lighting:FindFirstChild("BLRSky") then
            Lighting.BLRSky:Destroy()
            if origSky then origSky.Parent = Lighting end
        end
    end
end)
local origAmb, origBright = Lighting.Ambient, Lighting.Brightness
spawn(function()
    while task.wait(0.2) do
        if state.Bright then Lighting.Ambient = Color3.fromRGB(255,255,255); Lighting.Brightness = 2
        else Lighting.Ambient = origAmb; Lighting.Brightness = origBright end
    end
end)

-- SHAHED
local shahedModels = {}
local function createShaheds()
    if #shahedModels > 0 then return end
    for i = 1, CONFIG.ShahedCount do
        local model = Instance.new("Model"); model.Name = "BLR_Shahed_" .. i
        local body = Instance.new("WedgePart"); body.Name = "Body"
        body.Size = Vector3.new(1.2, 0.6, 4); body.Anchored = true; body.CanCollide = false
        body.Material = Enum.Material.Metal; body.Color = Color3.fromRGB(70, 70, 75); body.Parent = model
        local wingL = Instance.new("WedgePart"); wingL.Name = "WingL"
        wingL.Size = Vector3.new(5, 0.2, 1.2); wingL.Anchored = true; wingL.CanCollide = false
        wingL.Material = Enum.Material.Metal; wingL.Color = Color3.fromRGB(60, 60, 65); wingL.Parent = model
        local wingR = wingL:Clone(); wingR.Name = "WingR"; wingR.Parent = model
        local tail = Instance.new("Part"); tail.Name = "Tail"
        tail.Size = Vector3.new(0.4, 0.8, 1.5); tail.Anchored = true; tail.CanCollide = false
        tail.Material = Enum.Material.Metal; tail.Color = Color3.fromRGB(50, 50, 55); tail.Parent = model
        local glow = Instance.new("Highlight", model)
        glow.FillColor = Color3.fromRGB(255, 30, 30); glow.OutlineColor = Color3.fromRGB(255, 0, 0); glow.FillTransparency = 0.55
        local trailAttach = Instance.new("Attachment"); trailAttach.Position = Vector3.new(0, 0, -2); trailAttach.Parent = body
        local trail = Instance.new("Trail"); trail.Attachment0 = trailAttach
        trail.Color = ColorSequence.new(Color3.fromRGB(255, 0, 0), Color3.fromRGB(255, 80, 0))
        trail.Lifetime = 0.6; trail.MinLength = 0; trail.Transparency = NumberSequence.new(0.2, 1); trail.Parent = body
        model.PrimaryPart = body; model.Parent = workspace
        table.insert(shahedModels, model)
    end
end
local function removeShaheds()
    for _, m in ipairs(shahedModels) do m:Destroy() end
    shahedModels = {}
end
RunService.RenderStepped:Connect(function()
    if state.Shahed and #shahedModels == 0 then createShaheds()
    elseif not state.Shahed and #shahedModels > 0 then removeShaheds() end
    if state.Shahed then
        local t = tick()
        local char = player.Character
        local baseY = 0
        if char then
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then baseY = hrp.Position.Y end
        end
        for i, model in ipairs(shahedModels) do
            local body = model:FindFirstChild("Body")
            local wingL = model:FindFirstChild("WingL")
            local wingR = model:FindFirstChild("WingR")
            local tail = model:FindFirstChild("Tail")
            if body then
                local offset = i * 36; local radius = 140
                local x = math.sin(t * 0.25 + offset) * radius
                local z = math.cos(t * 0.25 + offset) * radius
                local y = baseY + CONFIG.ShahedHeight + math.sin(t * 0.6 + offset) * 4
                local cf = CFrame.new(x, y, z) * CFrame.Angles(math.rad(90), math.rad(180), 0)
                body.CFrame = cf
                if wingL then wingL.CFrame = cf * CFrame.new(-2.5, 0, 0) * CFrame.Angles(0, 0, math.rad(20)) end
                if wingR then wingR.CFrame = cf * CFrame.new(2.5, 0, 0) * CFrame.Angles(0, 0, math.rad(-20)) end
                if tail then tail.CFrame = cf * CFrame.new(0, 0, 2.5) end
            end
        end
    end
end)
