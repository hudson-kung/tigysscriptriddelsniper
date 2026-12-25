-- Visual UI mockup. Use as a LocalScript in StarterPlayerScripts.
local player = game:GetService("Players").LocalPlayer
local input = game:GetService("UserInputService")
local playerGui = player:WaitForChild("PlayerGui")
local old = playerGui:FindFirstChild("TigyRiddleUI")
if old then old:Destroy() end

local function make(class, parent, properties)
	local object = Instance.new(class)
	for key, value in pairs(properties) do object[key] = value end
	object.Parent = parent
	return object
end
local function round(object, radius)
	make("UICorner", object, {CornerRadius = UDim.new(0, radius)})
end
local gui = make("ScreenGui", playerGui, {Name = "TigyRiddleUI", ResetOnSpawn = false})
local panel = make("Frame", gui, {
	Size = UDim2.fromOffset(380, 225), Position = UDim2.new(0.5, -190, 0.5, -112),
	BackgroundColor3 = Color3.fromRGB(255, 128, 24), BorderSizePixel = 0,
})
round(panel, 20)
local scale = make("UIScale", panel, {Scale = 1})
local function resize()
	local camera = workspace.CurrentCamera
	if camera then scale.Scale = math.max(0.1, math.min(1, (camera.ViewportSize.X - 24) / 380, (camera.ViewportSize.Y - 24) / 225)) end
end
resize()
if workspace.CurrentCamera then workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(resize) end
local header = make("Frame", panel, {Size = UDim2.new(1, -55, 0, 67), BackgroundTransparency = 1})
local title = make("TextLabel", header, {
	Position = UDim2.fromOffset(22, 14), Size = UDim2.new(1, -22, 0, 38),
	BackgroundTransparency = 1, Text = "RIDDLER SNIPER", Font = Enum.Font.GothamBlack,
	TextSize = 22, TextColor3 = Color3.fromRGB(49, 24, 9), TextXAlignment = Enum.TextXAlignment.Left,
})
local drag = make("UIDragDetector", header, {ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset})
local start
drag.DragStart:Connect(function() start = panel.Position end)
drag.DragContinue:Connect(function()
	if start then
		local delta = drag.DragUDim2
		panel.Position = UDim2.new(start.X.Scale, start.X.Offset + delta.X.Offset, start.Y.Scale, start.Y.Offset + delta.Y.Offset)
	end
end)
local minimize = make("TextButton", panel, {
	Position = UDim2.new(1, -50, 0, 17), Size = UDim2.fromOffset(34, 34),
	BackgroundColor3 = Color3.fromRGB(225, 97, 9), BorderSizePixel = 0,
	Text = "−", TextColor3 = Color3.fromRGB(255, 245, 232), TextSize = 22, Font = Enum.Font.GothamBold,
})
round(minimize, 10)
local body = make("Frame", panel, {Position = UDim2.fromOffset(0, 67), Size = UDim2.fromOffset(380, 158), BackgroundTransparency = 1})
local caption = make("TextLabel", body, {
	Position = UDim2.fromOffset(22, 5), Size = UDim2.fromOffset(335, 22),
	BackgroundTransparency = 1, Text = "RIDDLE ANSWER", Font = Enum.Font.GothamBold,
	TextSize = 13, TextColor3 = Color3.fromRGB(86, 40, 8), TextXAlignment = Enum.TextXAlignment.Left,
})
local answer = make("TextLabel", body, {
	Position = UDim2.fromOffset(22, 34), Size = UDim2.fromOffset(336, 85),
	BackgroundColor3 = Color3.fromRGB(255, 237, 216), BorderSizePixel = 0,
	Text = "Waiting for an answer...", TextColor3 = Color3.fromRGB(129, 76, 43),
	TextSize = 16, Font = Enum.Font.GothamMedium, TextWrapped = true,
})
round(answer, 13)
local footer = make("TextLabel", body, {
	Position = UDim2.fromOffset(22, 127), Size = UDim2.fromOffset(336, 20), BackgroundTransparency = 1,
	Text = "Drag the header to move  •  Right Shift to hide", TextSize = 11,
	TextColor3 = Color3.fromRGB(99, 46, 12), Font = Enum.Font.Gotham, TextXAlignment = Enum.TextXAlignment.Center,
})
minimize.Activated:Connect(function()
	body.Visible = not body.Visible
	panel.Size = UDim2.fromOffset(380, body.Visible and 225 or 67)
	minimize.Text = body.Visible and "−" or "+"
end)
input.InputBegan:Connect(function(key, processed)
	if not processed and key.KeyCode == Enum.KeyCode.RightShift then panel.Visible = not panel.Visible end
end)
