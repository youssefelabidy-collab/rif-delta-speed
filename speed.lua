-- Z3R0 // RiF Hub - Speed Slider Module
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local minSpeed = 16
local maxSpeed = 300
local targetSpeed = 50
local defaultSpeed = 16
local enabled = false
local draggingSlider = false

local function getHumanoid()
    local char = player.Character or player.CharacterAdded:Wait()
    return char:FindFirstChildOfClass("Humanoid")
end

local gui = Instance.new("ScreenGui")
gui.Name = "RiFHub_SpeedUI"
gui.ResetOnSpawn = false
gui.Parent = gethui and gethui() or player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 250, 0, 145)
frame.Position = UDim2.new(0.5, -125, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(0.9, 0, 0, 24)
titleLbl.Position = UDim2.new(0.05, 0, 0.06, 0)
titleLbl.BackgroundTransparency = 1
titleLbl.TextColor3 = Color3.fromRGB(0, 255, 170)
titleLbl.Font = Enum.Font.Code
titleLbl.TextSize = 13
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Text = "SPEED : " .. tostring(targetSpeed)
titleLbl.Parent = frame

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0.9, 0, 0, 34)
toggleBtn.Position = UDim2.new(0.05, 0, 0.25, 0)
toggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
toggleBtn.TextColor3 = Color3.fromRGB(230, 230, 235)
toggleBtn.Font = Enum.Font.Code
toggleBtn.TextSize = 14
toggleBtn.Text = "STATUS : OFF"
toggleBtn.Parent = frame

local track = Instance.new("Frame")
track.Size = UDim2.new(0.9, 0, 0, 10)
track.Position = UDim2.new(0.05, 0, 0.62, 0)
track.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
track.BorderSizePixel = 0
track.Parent = frame

local fill = Instance.new("Frame")
local initAlpha = math.clamp((targetSpeed - minSpeed) / (maxSpeed - minSpeed), 0, 1)
fill.Size = UDim2.new(initAlpha, 0, 1, 0)
fill.BackgroundColor3 = Color3.fromRGB(0, 255, 170)
fill.BorderSizePixel = 0
fill.Parent = track

local knob = Instance.new("TextButton")
knob.Size = UDim2.new(0, 18, 0, 18)
knob.Position = UDim2.new(initAlpha, -9, 0.5, -9)
knob.BackgroundColor3 = Color3.fromRGB(240, 240, 245)
knob.BorderSizePixel = 0
knob.Text = ""
knob.Parent = track

local rangeLbl = Instance.new("TextLabel")
rangeLbl.Size = UDim2.new(0.9, 0, 0, 18)
rangeLbl.Position = UDim2.new(0.05, 0, 0.78, 0)
rangeLbl.BackgroundTransparency = 1
rangeLbl.TextColor3 = Color3.fromRGB(140, 140, 150)
rangeLbl.Font = Enum.Font.Code
rangeLbl.TextSize = 11
rangeLbl.TextXAlignment = Enum.TextXAlignment.Left
rangeLbl.Text = "RANGE: " .. minSpeed .. " - " .. maxSpeed
rangeLbl.Parent = frame

local function updateFromX(inputX)
    local absPos = track.AbsolutePosition.X
    local absSize = track.AbsoluteSize.X
    if absSize <= 0 then return end

    local alpha = math.clamp((inputX - absPos) / absSize, 0, 1)
    local value = math.floor(minSpeed + (maxSpeed - minSpeed) * alpha + 0.5)
    local snappedAlpha = (value - minSpeed) / (maxSpeed - minSpeed)

    targetSpeed = value
    fill.Size = UDim2.new(snappedAlpha, 0, 1, 0)
    knob.Position = UDim2.new(snappedAlpha, -9, 0.5, -9)
    titleLbl.Text = "SPEED : " .. tostring(targetSpeed)
end

knob.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingSlider = true
    end
end)

track.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingSlider = true
        updateFromX(input.Position.X)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        updateFromX(input.Position.X)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingSlider = false
    end
end)

toggleBtn.MouseButton1Click:Connect(function()
    enabled = not enabled
    toggleBtn.Text = enabled and "STATUS : ON" or "STATUS : OFF"
    toggleBtn.TextColor3 = enabled and Color3.fromRGB(0, 255, 170) or Color3.fromRGB(230, 230, 235)

    local hum = getHumanoid()
    if hum and not enabled then
        hum.WalkSpeed = defaultSpeed
    end
end)

RunService.Heartbeat:Connect(function()
    if not enabled then return end
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum and hum.WalkSpeed ~= targetSpeed then
        hum.WalkSpeed = targetSpeed
    end
end)
