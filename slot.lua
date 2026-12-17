--[[
	Slot 4 Macro (Fast)
	Only presses the "4" key repeatedly
	
	Place as LocalScript in:
	StarterPlayer > StarterPlayerScripts
]]

local Players = game:GetService("Players")
local VIM = game:GetService("VirtualInputManager")
local player = Players.LocalPlayer

--// Settings (easy to edit)
local KEY = Enum.KeyCode.Four          -- Slot 4
local DEFAULT_DELAY = 0.20             -- Very fast (lower = faster)

--// State
local isEnabled = false
local delay = DEFAULT_DELAY
local loopThread = nil

--// UI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "Slot4Macro"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 140, 0, 100)
frame.Position = UDim2.new(0, 12, 0.5, -50)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 22)
title.BackgroundTransparency = 1
title.Text = "Slot 4 Macro"
title.TextColor3 = Color3.fromRGB(230, 230, 230)
title.TextSize = 14
title.Font = Enum.Font.GothamBold
title.Parent = frame

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -12, 0, 18)
status.Position = UDim2.new(0, 6, 0, 24)
status.BackgroundTransparency = 1
status.Text = "Status: OFF"
status.TextColor3 = Color3.fromRGB(170, 170, 170)
status.TextSize = 12
status.Font = Enum.Font.Gotham
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = frame

local delayBox = Instance.new("TextBox")
delayBox.Size = UDim2.new(1, -12, 0, 22)
delayBox.Position = UDim2.new(0, 6, 0, 44)
delayBox.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
delayBox.Text = tostring(DEFAULT_DELAY)
delayBox.PlaceholderText = "Delay"
delayBox.TextColor3 = Color3.fromRGB(255, 255, 255)
delayBox.TextSize = 13
delayBox.Font = Enum.Font.Gotham
delayBox.ClearTextOnFocus = false
delayBox.Parent = frame

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 6)
boxCorner.Parent = delayBox

local toggle = Instance.new("TextButton")
toggle.Size = UDim2.new(1, -12, 0, 28)
toggle.Position = UDim2.new(0, 6, 1, -34)
toggle.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
toggle.Text = "OFF"
toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
toggle.TextSize = 15
toggle.Font = Enum.Font.GothamBold
toggle.Parent = frame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 7)
btnCorner.Parent = toggle

--// Press the 4 key
local function press4()
	VIM:SendKeyEvent(true, KEY, false, game)
	task.wait(0.01)
	VIM:SendKeyEvent(false, KEY, false, game)
end

--// Loop
local function startLoop()
	if loopThread then return end
	
	loopThread = task.spawn(function()
		while isEnabled do
			press4()
			task.wait(delay)
		end
		loopThread = nil
	end)
end

--// Toggle
toggle.MouseButton1Click:Connect(function()
	isEnabled = not isEnabled
	
	if isEnabled then
		toggle.Text = "ON"
		toggle.BackgroundColor3 = Color3.fromRGB(30, 130, 60)
		status.Text = "Status: ON (4)"
		startLoop()
	else
		toggle.Text = "OFF"
		toggle.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
		status.Text = "Status: OFF"
	end
end)

--// Delay change
delayBox.FocusLost:Connect(function()
	local val = tonumber(delayBox.Text)
	if val and val >= 0.01 then
		delay = val
		delayBox.Text = string.format("%.2f", delay)
	else
		delayBox.Text = tostring(delay)
	end
end)


print("Slot 4 Macro ready")
