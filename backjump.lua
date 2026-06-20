local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "BackJumpGUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Background Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 170)
frame.Position = UDim2.new(0.5, -150, 0.5, -85)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BackgroundTransparency = 0.15
frame.Parent = gui

local frameStroke = Instance.new("UIStroke")
frameStroke.Color = Color3.fromRGB(0, 0, 0)
frameStroke.Thickness = 3
frameStroke.Parent = frame

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundTransparency = 1
title.Text = "SCRIPT BACK JUMP BY DTEX"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.Parent = frame

local titleStroke = Instance.new("UIStroke")
titleStroke.Color = Color3.fromRGB(0, 0, 0)
titleStroke.Thickness = 2
titleStroke.Parent = title

-- Info Label
local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -20, 0, 35)
info.Position = UDim2.new(0, 10, 0, 45)
info.BackgroundTransparency = 1
info.Text = "Status: OFF"
info.TextColor3 = Color3.fromRGB(255,255,255)
info.Font = Enum.Font.GothamBold
info.TextScaled = true
info.Parent = frame

local infoStroke = Instance.new("UIStroke")
infoStroke.Color = Color3.fromRGB(0,0,0)
infoStroke.Thickness = 2
infoStroke.Parent = info

-- Credit Label
local credit = Instance.new("TextLabel")
credit.Size = UDim2.new(1, -20, 0, 25)
credit.Position = UDim2.new(0, 10, 0, 80)
credit.BackgroundTransparency = 1
credit.Text = "Back Jump Toggle"
credit.TextColor3 = Color3.fromRGB(255,255,255)
credit.Font = Enum.Font.Gotham
credit.TextScaled = true
credit.Parent = frame

local creditStroke = Instance.new("UIStroke")
creditStroke.Color = Color3.fromRGB(0,0,0)
creditStroke.Thickness = 2
creditStroke.Parent = credit

-- BackJump Button
local backBtn = Instance.new("TextButton")
backBtn.Size = UDim2.new(0.7, 0, 0, 40)
backBtn.Position = UDim2.new(0.15, 0, 0, 115)
backBtn.Text = "BACKJUMP"
backBtn.Font = Enum.Font.GothamBold
backBtn.TextScaled = true
backBtn.TextColor3 = Color3.fromRGB(255,255,255)
backBtn.BackgroundColor3 = Color3.fromRGB(45, 120, 255)
backBtn.Parent = frame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0,8)
btnCorner.Parent = backBtn

local btnStroke = Instance.new("UIStroke")
btnStroke.Color = Color3.fromRGB(0,0,0)
btnStroke.Thickness = 2
btnStroke.Parent = backBtn

-- Close Button
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.Text = "X"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextScaled = true
closeBtn.TextColor3 = Color3.fromRGB(255,255,255)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
closeBtn.Parent = frame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0,8)
closeCorner.Parent = closeBtn

local closeStroke = Instance.new("UIStroke")
closeStroke.Color = Color3.fromRGB(0,0,0)
closeStroke.Thickness = 2
closeStroke.Parent = closeBtn

-- Back Jump Logic
local enabled = false

backBtn.MouseButton1Click:Connect(function()
	enabled = not enabled

	if enabled then
		info.Text = "Status: ON"
		backBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
	else
		info.Text = "Status: OFF"
		backBtn.BackgroundColor3 = Color3.fromRGB(45, 120, 255)
	end
end)

closeBtn.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

UIS.JumpRequest:Connect(function()
	if not enabled then
		return
	end

	local character = player.Character
	if not character then
		return
	end

	local hrp = character:FindFirstChild("HumanoidRootPart")
	local humanoid = character:FindFirstChildOfClass("Humanoid")

	if hrp and humanoid then
		task.wait(0.05)
		hrp.AssemblyLinearVelocity =
			(-hrp.CFrame.LookVector * 50) +
			Vector3.new(0, 35, 0)
	end
end)
