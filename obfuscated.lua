local _0x4CBB = game:GetService("Players")
local _0x29A8 = game:GetService("RunService")
local _0xE6C1 = game:GetService("UserInputService")
local _0x13CB = game:GetService("Lighting")
local _0x8518 = game:GetService("TweenService")
local _0xD308 = _0x4CBB.LocalPlayer
local _0x84E1 = workspace.CurrentCamera
local _0xB285 = _0xD308:FindFirstChildOfClass("PlayerGui") or _0xD308:WaitForChild("PlayerGui", 10)
if not _0xB285 then return end
local _0x2AE9 = {
AimSmooth = 0.25, AimDist = 500, AimFOV = 90, AimPart ="Head",
TrigPart ="Head", TrigFOV = 5,
}local _0x61AF = Instance.new("ScreenGui")
_0x61AF.Name ="BLRGui"; _0x61AF.ResetOnSpawn = false; _0x61AF.IgnoreGuiInset = true; _0x61AF.DisplayOrder = 2147483647; _0x61AF.Parent = _0xB285
local _0x42F1 = Instance.new("Frame")
_0x42F1.Size = UDim2.new(0, 360, 0, 440); _0x42F1.Position = UDim2.new(0, 24, 0.5, -220)
_0x42F1.BackgroundColor3 = Color3.fromRGB(16, 16, 20); _0x42F1.BorderSizePixel = 0; _0x42F1.Active = true; _0x42F1.Draggable = true; _0x42F1.Parent = _0x61AF
Instance.new("UICorner", _0x42F1).CornerRadius = UDim.new(0, 12)
local _0x429B = Instance.new("UIStroke", _0x42F1); _0x429B.Color = Color3.fromRGB(60, 60, 75); _0x429B.Transparency = 0.4
local _0xC921 = Instance.new("Frame", _0x42F1)
_0xC921.Size = UDim2.new(1, 0, 0, 44); _0xC921.BackgroundTransparency = 1
local _0x93CB = Instance.new("TextLabel", _0xC921)
_0x93CB.Size = UDim2.new(0, 150, 1, 0); _0x93CB.Position = UDim2.new(0, 16, 0, 0)
_0x93CB.BackgroundTransparency = 1; _0x93CB.Text ="BLR"; _0x93CB.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x93CB.Font = Enum.Font.GothamBold; _0x93CB.TextSize = 16; _0x93CB.TextXAlignment = Enum.TextXAlignment.Left
local _0x1F2B = Instance.new("Frame", _0xC921)
_0x1F2B.Size = UDim2.new(0, 150, 0, 30); _0x1F2B.Position = UDim2.new(1, -166, 0.5, -15)
_0x1F2B.BackgroundColor3 = Color3.fromRGB(26, 26, 34); _0x1F2B.BorderSizePixel = 0
Instance.new("UICorner", _0x1F2B).CornerRadius = UDim.new(0, 6)
local _0x4A37 = Instance.new("Frame", _0x1F2B)
_0x4A37.Size = UDim2.new(0.5, -4, 1, -4); _0x4A37.Position = UDim2.new(0, 2, 0, 2)
_0x4A37.BackgroundColor3 = Color3.fromRGB(40, 40, 55); _0x4A37.BorderSizePixel = 0
Instance.new("UICorner", _0x4A37).CornerRadius = UDim.new(0, 4)
local _0xD0A1 = Instance.new("TextButton", _0x1F2B)
_0xD0A1.Size = UDim2.new(0.5, 0, 1, 0); _0xD0A1.BackgroundTransparency = 1; _0xD0A1.Text ="Fight"_0xD0A1.TextColor3 = Color3.fromRGB(255, 255, 255); _0xD0A1.Font = Enum.Font.GothamMedium; _0xD0A1.TextSize = 13; _0xD0A1.ZIndex = 2
local _0x85A2 = Instance.new("TextButton", _0x1F2B)
_0x85A2.Size = UDim2.new(0.5, 0, 1, 0); _0x85A2.Position = UDim2.new(0.5, 0, 0, 0); _0x85A2.BackgroundTransparency = 1; _0x85A2.Text ="Visuals"_0x85A2.TextColor3 = Color3.fromRGB(120, 120, 140); _0x85A2.Font = Enum.Font.GothamMedium; _0x85A2.TextSize = 13; _0x85A2.ZIndex = 2
local _0x0FC1 = Instance.new("ScrollingFrame", _0x42F1)
_0x0FC1.Size = UDim2.new(1, -24, 1, -60); _0x0FC1.Position = UDim2.new(0, 12, 0, 48)
_0x0FC1.BackgroundTransparency = 1; _0x0FC1.BorderSizePixel = 0; _0x0FC1.ScrollBarThickness = 2
_0x0FC1.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 100); _0x0FC1.CanvasSize = UDim2.new(0, 0, 0, 0)
local _0xAA56 = Instance.new("UIListLayout", _0x0FC1)
_0xAA56.SortOrder = Enum.SortOrder.LayoutOrder; _0xAA56.Padding = UDim.new(0, 8)
local _0x5132 = Instance.new("UIPadding", _0x0FC1); _0x5132.PaddingTop = UDim.new(0, 4)local _0xBB0B = {}
local function _0xC81D(parent, label, bindKey, order, initial, callback)
local _0x23B6 = Instance.new("Frame", parent)
_0x23B6.Size = UDim2.new(1, -4, 0, 48); _0x23B6.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
_0x23B6.BackgroundTransparency = 0.2; _0x23B6.BorderSizePixel = 0; _0x23B6.LayoutOrder = order
Instance.new("UICorner", _0x23B6).CornerRadius = UDim.new(0, 8)
local _0x4014 = Instance.new("TextLabel", _0x23B6)
_0x4014.Size = UDim2.new(1, -80, 0, 18); _0x4014.Position = UDim2.new(0, 12, 0, 6)
_0x4014.BackgroundTransparency = 1; _0x4014.Text = label; _0x4014.TextColor3 = Color3.fromRGB(240, 240, 245)
_0x4014.Font = Enum.Font.GothamMedium; _0x4014.TextSize = 13; _0x4014.TextXAlignment = Enum.TextXAlignment.Left
if bindKey then
local _0x510B = Instance.new("TextLabel", _0x23B6)
_0x510B.Size = UDim2.new(0, 60, 0, 14); _0x510B.Position = UDim2.new(0, 12, 0, 26)
_0x510B.BackgroundTransparency = 1; _0x510B.Text ="["..bindKey.Name.."]"; _0x510B.TextColor3 = Color3.fromRGB(120, 120, 140)
_0x510B.Font = Enum.Font.Gotham; _0x510B.TextSize = 11; _0x510B.TextXAlignment = Enum.TextXAlignment.Left
end
local _0xA1D6 = Instance.new("Frame", _0x23B6)
_0xA1D6.Size = UDim2.new(0, 36, 0, 20); _0xA1D6.Position = UDim2.new(1, -48, 0.5, -10)
_0xA1D6.BackgroundColor3 = Color3.fromRGB(50, 50, 65); _0xA1D6.BorderSizePixel = 0
Instance.new("UICorner", _0xA1D6).CornerRadius = UDim.new(1, 0)
local _0x7A31 = Instance.new("Frame", _0xA1D6)
_0x7A31.Size = UDim2.new(0, 14, 0, 14); _0x7A31.Position = UDim2.new(0, 3, 0.5, -7)
_0x7A31.BackgroundColor3 = Color3.fromRGB(200, 200, 210); _0x7A31.BorderSizePixel = 0
Instance.new("UICorner", _0x7A31).CornerRadius = UDim.new(1, 0)
local _0x230A = Instance.new("TextButton", _0x23B6)
_0x230A.Size = UDim2.new(1, 0, 1, 0); _0x230A.BackgroundTransparency = 1; _0x230A.Text =""local _0x46E3 = initial or false
local function _0x2D19()
_0x8518:Create(_0xA1D6, TweenInfo.new(0.2), { BackgroundColor3 = _0x46E3 and Color3.fromRGB(220, 60, 60) or Color3.fromRGB(50, 50, 65) }):Play()
_0x8518:Create(_0x7A31, TweenInfo.new(0.2), { Position = _0x46E3 and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7) }):Play()
end
local function _0x8BC8()
_0x46E3 = not _0x46E3
_0x2D19()
if callback then callback(_0x46E3) end
end
_0x230A.MouseButton1Click:Connect(_0x8BC8)
if bindKey then
table.insert(_0xBB0B, { key = bindKey, fn = _0x8BC8 })
end
_0x2D19()
return { _0x8BC8 = _0x8BC8, get = function() return _0x46E3 end }
endlocal _0x8676 = Instance.new("Frame", _0x0FC1); _0x8676.Size = UDim2.new(1, 0, 1, 0); _0x8676.BackgroundTransparency = 1
local _0x8521 = Instance.new("UIListLayout", _0x8676); _0x8521.SortOrder = Enum.SortOrder.LayoutOrder; _0x8521.Padding = UDim.new(0, 8)
local _0x2760 = Instance.new("Frame", _0x0FC1); _0x2760.Size = UDim2.new(1, 0, 1, 0); _0x2760.BackgroundTransparency = 1; _0x2760.Visible = false
local _0xF2CE = Instance.new("UIListLayout", _0x2760); _0xF2CE.SortOrder = Enum.SortOrder.LayoutOrder; _0xF2CE.Padding = UDim.new(0, 8)
_0xD0A1.MouseButton1Click:Connect(function()
_0x8676.Visible = true; _0x2760.Visible = false
_0xD0A1.TextColor3 = Color3.fromRGB(255, 255, 255); _0x85A2.TextColor3 = Color3.fromRGB(120, 120, 140)
_0x8518:Create(_0x4A37, TweenInfo.new(0.15), { Position = UDim2.new(0, 2, 0, 2) }):Play()
end)
_0x85A2.MouseButton1Click:Connect(function()
_0x8676.Visible = false; _0x2760.Visible = true
_0xD0A1.TextColor3 = Color3.fromRGB(120, 120, 140); _0x85A2.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x8518:Create(_0x4A37, TweenInfo.new(0.15), { Position = UDim2.new(0.5, -2, 0, 2) }):Play()
end)_0xC81D(_0x8676,"Aimbot", Enum.KeyCode.E, 1, false, function(on) _0x2AE9.AimEnabled = on end)
_0xC81D(_0x8676,"Triggerbot", Enum.KeyCode.Q, 2, false, function(on) _0x2AE9.TrigEnabled = on end)local _0x67E9 = {}
_0xC81D(_0x2760,"Glass Arms", Enum.KeyCode.F, 1, false, function(on) _0x67E9.Glass = on end)
_0xC81D(_0x2760,"Skybox", Enum.KeyCode.X, 2, false, function(on) _0x67E9.Sky = on end)
_0xC81D(_0x2760,"Fullbright", Enum.KeyCode.C, 3, false, function(on) _0x67E9.Bright = on end)
_0xC81D(_0x2760,"Player Glow", Enum.KeyCode.V, 4, false, function(on) _0x67E9.Glow = on end)
_0xC81D(_0x2760,"Tracers", Enum.KeyCode.T, 5, false, function(on) _0x67E9.Tracers = on end)
_0xC81D(_0x2760,"Ghosts", Enum.KeyCode.G, 6, false, function(on) _0x67E9.Ghosts = on end)
_0xC81D(_0x2760,"Skeleton", Enum.KeyCode.H, 7, false, function(on) _0x67E9.Skeleton = on end)
_0xC81D(_0x2760,"Name ESP", Enum.KeyCode.B, 8, false, function(on) _0x67E9.NameESP = on end)
_0xC81D(_0x2760,"Head Dot", Enum.KeyCode.N, 9, false, function(on) _0x67E9.Dot = on end)
_0xC81D(_0x2760,"Box ESP", Enum.KeyCode.M, 10, false, function(on) _0x67E9.Box = on end)
_0xC81D(_0x2760,"FOV Circle", Enum.KeyCode.Z, 11, false, function(on) _0x67E9.FOV = on end)_0xE6C1.InputBegan:Connect(function(input, processed)
if processed then return end
for _, t in ipairs(_0xBB0B) do
if input.KeyCode == t.key then
t.fn()
break
end
end
end)local _0xF780, _0x8AE1 = pcall(function()
local function _0xEB7D(_0xBEBD) return _0xBEBD and _0xBEBD:FindFirstChild("Humanoid") and _0xBEBD.Humanoid.Health > 0 end_0x29A8.RenderStepped:Connect(function()
if not _0x2AE9.AimEnabled then return end
local _0x6FB1 = _0x84E1.CFrame.Position; local _0xDD7D = _0x84E1.CFrame.LookVector
local _0x7372, _0x870A = nil, math.huge
for _, o in ipairs(_0x4CBB:GetPlayers()) do
if o ~= _0xD308 and _0xEB7D(o.Character) then
local _0x481B = o.Character:FindFirstChild(_0x2AE9.AimPart) or o.Character:FindFirstChild("Head")
if _0x481B then
local _0xBE76 = _0x481B.Position - _0x6FB1; local _0x7F5D = _0xBE76.Magnitude
local _0x5EBC = math.deg(math.acos(math.clamp(_0xDD7D:Dot(_0xBE76.Unit), -1, 1)))
if _0x7F5D <= _0x2AE9.AimDist and _0x5EBC <= _0x2AE9.AimFOV and _0x7F5D < _0x870A then _0x7372, _0x870A = _0x481B, _0x7F5D end
end
end
end
if _0x7372 then
local _0xB4C9 = _0x84E1.CFrame
_0x84E1.CFrame = _0xB4C9:Lerp(CFrame.lookAt(_0xB4C9.Position, _0x7372.Position), _0x2AE9.AimSmooth)
end
end)_0x29A8.RenderStepped:Connect(function()
if not _0x2AE9.TrigEnabled then return end
local _0x6FB1 = _0x84E1.CFrame.Position; local _0xDD7D = _0x84E1.CFrame.LookVector
for _, o in ipairs(_0x4CBB:GetPlayers()) do
if o ~= _0xD308 and _0xEB7D(o.Character) then
local _0x481B = o.Character:FindFirstChild(_0x2AE9.TrigPart) or o.Character:FindFirstChild("Head")
if _0x481B then
local _0xBE76 = _0x481B.Position - _0x6FB1
local _0x5EBC = math.deg(math.acos(math.clamp(_0xDD7D:Dot(_0xBE76.Unit), -1, 1)))
if _0x5EBC <= _0x2AE9.TrigFOV then
pcall(function() game:GetService("VirtualUser"):ClickButton1(Vector2.new(0,0), _0x84E1.CFrame) end)
break
end
end
end
end
end)local _0xB771 = {}
local function _0xA2E6(_0x6CBF)
if _0xB771[_0x6CBF] then
for _, _0x7F5D in pairs(_0xB771[_0x6CBF]) do if _0x7F5D.Remove then _0x7F5D:Remove() end end
_0xB771[_0x6CBF] = nil
end
end
_0x29A8.RenderStepped:Connect(function()
for _, o in ipairs(_0x4CBB:GetPlayers()) do
if o ~= _0xD308 and _0xEB7D(o.Character) then
local _0x6CBF = o.Character
local _0x20D3 = _0x6CBF:FindFirstChild("Head")
local _0x17CF = _0x6CBF:FindFirstChild("HumanoidRootPart")
if (not _0x67E9.Box and not _0x67E9.NameESP and not _0x67E9.Dot and not _0x67E9.Skeleton) and _0xB771[_0x6CBF] then
_0xA2E6(_0x6CBF)
end
if _0x20D3 and _0x17CF then
local _0x86D8, _0xB810 = _0x84E1:WorldToViewportPoint(_0x20D3.Position + Vector3.new(0,0.5,0))
local _0x74FA = _0x84E1:WorldToViewportPoint(_0x17CF.Position - Vector3.new(0,3,0))
if _0xB810 then
if not _0xB771[_0x6CBF] then _0xB771[_0x6CBF] = {} end
if _0x67E9.Box then
if not _0xB771[_0x6CBF].Box then
_0xB771[_0x6CBF].Box = Drawing.new("Square")
_0xB771[_0x6CBF].Box.Thickness = 1; _0xB771[_0x6CBF].Box.Color = Color3.fromRGB(255,50,50); _0xB771[_0x6CBF].Box.Filled = false
end
local _0xD94C = math.abs(_0x86D8.Y - _0x74FA.Y); local _0xAA17 = _0xD94C * 0.6
_0xB771[_0x6CBF].Box.Size = Vector2.new(_0xAA17, _0xD94C)
_0xB771[_0x6CBF].Box.Position = Vector2.new(_0x86D8.X - _0xAA17/2, _0x86D8.Y)
_0xB771[_0x6CBF].Box.Visible = true
elseif _0xB771[_0x6CBF].Box then
_0xB771[_0x6CBF].Box.Visible = false
end
if _0x67E9.NameESP then
if not _0xB771[_0x6CBF].Name then
_0xB771[_0x6CBF].Name = Drawing.new("Text")
_0xB771[_0x6CBF].Name.Size = 14; _0xB771[_0x6CBF].Name.Center = true; _0xB771[_0x6CBF].Name.Outline = true
_0xB771[_0x6CBF].Name.Color = Color3.fromRGB(255,255,255); _0xB771[_0x6CBF].Name.Font = 2
end
_0xB771[_0x6CBF].Name.Text = o.Name
_0xB771[_0x6CBF].Name.Position = Vector2.new(_0x86D8.X, _0x86D8.Y - 20)
_0xB771[_0x6CBF].Name.Visible = true
elseif _0xB771[_0x6CBF].Name then
_0xB771[_0x6CBF].Name.Visible = false
end
if _0x67E9.Dot then
if not _0xB771[_0x6CBF].Dot then
_0xB771[_0x6CBF].Dot = Drawing.new("Circle")
_0xB771[_0x6CBF].Dot.Thickness = 2; _0xB771[_0x6CBF].Dot.Radius = 4; _0xB771[_0x6CBF].Dot.Filled = true
_0xB771[_0x6CBF].Dot.Color = Color3.fromRGB(255,50,50)
end
_0xB771[_0x6CBF].Dot.Position = Vector2.new(_0x86D8.X, _0x86D8.Y)
_0xB771[_0x6CBF].Dot.Visible = true
elseif _0xB771[_0x6CBF].Dot then
_0xB771[_0x6CBF].Dot.Visible = false
end
if _0x67E9.Skeleton then
if not _0xB771[_0x6CBF].Line then
_0xB771[_0x6CBF].Line = Drawing.new("Line")
_0xB771[_0x6CBF].Line.Thickness = 1; _0xB771[_0x6CBF].Line.Color = Color3.fromRGB(255,255,255)
end
_0xB771[_0x6CBF].Line.From = Vector2.new(_0x86D8.X, _0x86D8.Y)
_0xB771[_0x6CBF].Line.To = Vector2.new(_0x74FA.X, _0x74FA.Y)
_0xB771[_0x6CBF].Line.Visible = true
elseif _0xB771[_0x6CBF].Line then
_0xB771[_0x6CBF].Line.Visible = false
end
else
_0xA2E6(_0x6CBF)
end
end
else
_0xA2E6(o.Character)
end
end
end)local _0x84DC = {"LeftHand","RightHand","LeftLowerArm","RightLowerArm","LeftUpperArm","RightUpperArm"}
_0x29A8.RenderStepped:Connect(function()
if not _0x67E9.Glass then return end
local _0xBEBD = _0xD308.Character; if not _0xBEBD then return end
for _, n in ipairs(_0x84DC) do
local _0x481B = _0xBEBD:FindFirstChild(n); if _0x481B and _0x481B:IsA("BasePart") then _0x481B.LocalTransparencyModifier = 0.7 end
end
end)_0x29A8.RenderStepped:Connect(function()
for _, o in ipairs(_0x4CBB:GetPlayers()) do
if o ~= _0xD308 and _0xEB7D(o.Character) then
if _0x67E9.Glow then
if not o.Character:FindFirstChild("BLRGlow") then
local _0xD94C = Instance.new("Highlight", o.Character); _0xD94C.Name ="BLRGlow"_0xD94C.FillColor = Color3.fromRGB(255, 50, 50); _0xD94C.FillTransparency = 0.5; _0xD94C.OutlineColor = Color3.fromRGB(255,255,255)
end
else
local _0xD94C = o.Character:FindFirstChild("BLRGlow"); if _0xD94C then _0xD94C:Destroy() end
end
end
end
end)local _0xA3F3 = {}
_0x29A8.RenderStepped:Connect(function()
for _, o in ipairs(_0x4CBB:GetPlayers()) do
if o ~= _0xD308 and _0xEB7D(o.Character) and o.Character:FindFirstChild("Head") then
if _0x67E9.Ghosts then
if not _0xA3F3[o] then
local _0x481B = Instance.new("Part"); _0x481B.Size = Vector3.new(1, 2, 1); _0x481B.Transparency = 0.5
_0x481B.Color = Color3.fromRGB(200, 220, 255); _0x481B.Material = Enum.Material.Neon
_0x481B.CanCollide = false; _0x481B.Anchored = true; _0x481B.Parent = workspace
_0xA3F3[o] = _0x481B
end
_0xA3F3[o].CFrame = CFrame.new(o.Character.Head.Position + Vector3.new(0, 3.5, 0)) * CFrame.Angles(0, tick() * 1.5, 0)
elseif _0xA3F3[o] then _0xA3F3[o]:Destroy(); _0xA3F3[o] = nil end
elseif _0xA3F3[o] then _0xA3F3[o]:Destroy(); _0xA3F3[o] = nil end
end
end)local _0x555B = {}
_0x29A8.RenderStepped:Connect(function()
for _, o in ipairs(_0x4CBB:GetPlayers()) do
if o ~= _0xD308 and _0xEB7D(o.Character) and o.Character:FindFirstChild("Head") then
if _0x67E9.Tracers then
if not _0x555B[o] then
local _0x5EBC = Instance.new("Attachment", _0x84E1)
local _0x510B = Instance.new("Attachment", o.Character.Head)
local _0x9EAE = Instance.new("Beam", _0x84E1)
_0x9EAE.Attachment0 = _0x5EBC; _0x9EAE.Attachment1 = _0x510B; _0x9EAE.Width0 = 0.1; _0x9EAE.Width1 = 0.1
_0x9EAE.Color = ColorSequence.new(Color3.fromRGB(255,50,50)); _0x9EAE.FaceCamera = true
_0x555B[o] = {_0x9EAE, _0x5EBC, _0x510B}
end
elseif _0x555B[o] then
for _, ob in ipairs(_0x555B[o]) do ob:Destroy() end
_0x555B[o] = nil
end
elseif _0x555B[o] then
for _, ob in ipairs(_0x555B[o]) do ob:Destroy() end
_0x555B[o] = nil
end
end
end)local _0x049F = Drawing.new("Circle")
_0x049F.Thickness = 1; _0x049F.Radius = _0x2AE9.AimFOV; _0x049F.Filled = false
_0x049F.Color = Color3.fromRGB(255, 255, 255); _0x049F.Visible = false
_0x29A8.RenderStepped:Connect(function()
_0x049F.Visible = _0x67E9.FOV
if _0x67E9.FOV then
_0x049F.Position = _0x84E1.ViewportSize / 2
end
end)local _0x3223 = _0x13CB:FindFirstChildOfClass("Sky")
spawn(function()
while task.wait(0.5) do
if _0x67E9.Sky and not _0x13CB:FindFirstChild("BLRSky") then
local _0xF1C5 = Instance.new("Sky"); _0xF1C5.Name ="BLRSky"_0xF1C5.SkyboxBk ="rbxassetid://159454299"; _0xF1C5.SkyboxDn ="rbxassetid://159454296"_0xF1C5.SkyboxFt ="rbxassetid://159454293"; _0xF1C5.SkyboxLf ="rbxassetid://159454286"_0xF1C5.SkyboxRt ="rbxassetid://159454300"; _0xF1C5.SkyboxUp ="rbxassetid://159454288"_0xF1C5.Parent = _0x13CB
elseif not _0x67E9.Sky and _0x13CB:FindFirstChild("BLRSky") then
_0x13CB.BLRSky:Destroy()
if _0x3223 then _0x3223.Parent = _0x13CB end
end
end
end)
local _0xDAB5, _0x94D6 = _0x13CB.Ambient, _0x13CB.Brightness
spawn(function()
while task.wait(0.2) do
if _0x67E9.Bright then
_0x13CB.Ambient = Color3.fromRGB(255,255,255); _0x13CB.Brightness = 2
else
_0x13CB.Ambient = _0xDAB5; _0x13CB.Brightness = _0x94D6
end
end
end)
end)
if not _0xF780 then warn("[BLR] Ошибка: ".. tostring(_0x8AE1)) end