-- Visual mockup: put in a LocalScript in StarterPlayerScripts.
local player = game:GetService("Players").LocalPlayer
local input = game:GetService("UserInputService")
local pg = player:WaitForChild("PlayerGui")
local old = pg:FindFirstChild("TigyRiddleUI")
if old then old:Destroy() end
local function make(class, parent, props)
	local o = Instance.new(class)
	for k,v in pairs(props) do o[k] = v end
	o.Parent = parent
	return o
end
local function round(o, n) make("UICorner",o,{CornerRadius=UDim.new(0,n)}) end
local function border(o) make("UIStroke",o,{Color=Color3.fromRGB(36,36,51),Thickness=1.5}) end
local white, muted = Color3.fromRGB(239,240,255), Color3.fromRGB(137,146,176)
local purple, dark = Color3.fromRGB(113,123,255), Color3.fromRGB(21,21,32)
local gui=make("ScreenGui",pg,{Name="TigyRiddleUI",ResetOnSpawn=false})
local panel=make("Frame",gui,{Position=UDim2.new(.5,-255,.5,-222),Size=UDim2.fromOffset(510,444),BackgroundColor3=Color3.fromRGB(10,10,17),BorderSizePixel=0})
round(panel,27); border(panel)
local scale=make("UIScale",panel,{Scale=1})
local function resize()
	local cam=workspace.CurrentCamera
	if cam then scale.Scale=math.max(.1,math.min(1,(cam.ViewportSize.X-24)/510,(cam.ViewportSize.Y-24)/444)) end
end
resize()
if workspace.CurrentCamera then workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(resize) end
local function label(parent,s,x,y,w,h,size,color,font)
	return make("TextLabel",parent,{BackgroundTransparency=1,Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),Text=s,TextSize=size,TextColor3=color or white,Font=font or Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left})
end
local function card(parent,x,y,w,h)
	local o=make("Frame",parent,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundColor3=dark,BorderSizePixel=0})
	round(o,18); border(o); return o
end
local header=make("Frame",panel,{Size=UDim2.fromOffset(355,77),BackgroundTransparency=1})
local icon=make("Frame",header,{Position=UDim2.fromOffset(20,17),Size=UDim2.fromOffset(45,45),BackgroundColor3=Color3.fromRGB(62,52,255),BorderSizePixel=0}); round(icon,15)
local t=label(icon,"T",0,0,45,45,22,white,Enum.Font.GothamBold); t.TextXAlignment=Enum.TextXAlignment.Center
label(header,"Tigy AI Riddle Solver",80,17,280,25,18,white,Enum.Font.GothamBold)
label(header,"Listening for riddles",80,45,270,20,14,muted)
local drag=make("UIDragDetector",header,{ResponseStyle=Enum.UIDragDetectorResponseStyle.CustomOffset})
local start
drag.DragStart:Connect(function() start=panel.Position end)
drag.DragContinue:Connect(function()
	if start then local d=drag.DragUDim2; panel.Position=UDim2.new(start.X.Scale,start.X.Offset+d.X.Offset,start.Y.Scale,start.Y.Offset+d.Y.Offset) end
end)
local toggle=make("TextButton",panel,{Position=UDim2.fromOffset(372,24),Size=UDim2.fromOffset(60,33),BackgroundColor3=purple,Text="",BorderSizePixel=0}); round(toggle,17)
local knob=make("Frame",toggle,{Position=UDim2.fromOffset(32,4),Size=UDim2.fromOffset(25,25),BackgroundColor3=white,BorderSizePixel=0}); round(knob,13)
local mini=make("TextButton",panel,{Position=UDim2.fromOffset(450,20),Size=UDim2.fromOffset(42,42),BackgroundColor3=dark,Text="−",TextColor3=muted,TextSize=22,Font=Enum.Font.GothamBold,BorderSizePixel=0}); round(mini,14)
local body=make("Frame",panel,{Position=UDim2.fromOffset(0,77),Size=UDim2.fromOffset(510,367),BackgroundTransparency=1})
local statusCard=card(body,17,7,476,58)
local dot=make("Frame",statusCard,{Position=UDim2.fromOffset(22,22),Size=UDim2.fromOffset(15,15),BackgroundColor3=purple,BorderSizePixel=0}); round(dot,8)
local status=label(statusCard,"Listening for riddles",49,0,400,58,17,white)
local riddle=card(body,17,76,476,106)
label(riddle,"LAST RIDDLE",19,12,400,22,13,muted,Enum.Font.GothamBold)
local clue=label(riddle,"Nothing yet. Riddles are picked up automatically.",19,39,438,45,15,muted); clue.TextWrapped=true; clue.TextYAlignment=Enum.TextYAlignment.Top
local answer=card(body,17,193,476,127)
label(answer,"ANSWER",19,12,250,22,13,muted,Enum.Font.GothamBold)
local copy=make("TextButton",answer,{Position=UDim2.fromOffset(385,10),Size=UDim2.fromOffset(78,27),BackgroundColor3=Color3.fromRGB(10,10,17),Text="COPY",TextColor3=muted,TextSize=13,Font=Enum.Font.GothamBold,BorderSizePixel=0}); round(copy,10)
local answerText=label(answer,"—",0,45,476,58,30,muted,Enum.Font.GothamBold); answerText.TextXAlignment=Enum.TextXAlignment.Center
local footer=label(body,"RightShift to hide  •  drag header to move",0,329,510,25,13,Color3.fromRGB(105,112,136)); footer.TextXAlignment=Enum.TextXAlignment.Center
local enabled=true
toggle.Activated:Connect(function()
	enabled=not enabled; knob.Position=UDim2.fromOffset(enabled and 32 or 3,4)
	toggle.BackgroundColor3=enabled and purple or Color3.fromRGB(75,75,90)
	dot.BackgroundColor3=enabled and purple or muted
	status.Text=enabled and "Listening for riddles" or "Listening paused"
end)
copy.Activated:Connect(function()
	copy.Text="NO ANSWER"
	task.delay(1.5,function() if copy.Parent then copy.Text="COPY" end end)
end)
mini.Activated:Connect(function() body.Visible=not body.Visible; panel.Size=UDim2.fromOffset(510,body.Visible and 444 or 77); mini.Text=body.Visible and "−" or "+" end)
input.InputBegan:Connect(function(key,processed) if not processed and key.KeyCode==Enum.KeyCode.RightShift then panel.Visible=not panel.Visible end end)
