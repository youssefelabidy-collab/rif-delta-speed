-- Z3R0 // RiF Hub Core Loader
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "RiFHub_Core"
gui.ResetOnSpawn = false
gui.Parent = gethui and gethui() or player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 260, 0, 170)
main.Position = UDim2.new(0.5, -130, 0.2, 0)
main.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.Parent = gui

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -20, 0, 30)
header.Position = UDim2.new(0, 10, 0, 6)
header.BackgroundTransparency = 1
header.TextColor3 = Color3.fromRGB(0, 255, 170)
header.Font = Enum.Font.Code
header.TextSize = 15
header.TextXAlignment = Enum.TextXAlignment.Left
header.Text = "RiF HUB // CORE"
header.Parent = main

local speedBtn = Instance.new("TextButton")
speedBtn.Size = UDim2.new(0.9, 0, 0, 38)
speedBtn.Position = UDim2.new(0.05, 0, 0.3, 0)
speedBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 35)
speedBtn.TextColor3 = Color3.fromRGB(235, 235, 240)
speedBtn.Font = Enum.Font.Code
speedBtn.TextSize = 13
speedBtn.Text = "[ LOAD ] SPEED SLIDER"
speedBtn.Parent = main

local infoLbl = Instance.new("TextLabel")
infoLbl.Size = UDim2.new(0.9, 0, 0, 24)
infoLbl.Position = UDim2.new(0.05, 0, 0.72, 0)
infoLbl.BackgroundTransparency = 1
infoLbl.TextColor3 = Color3.fromRGB(130, 130, 145)
infoLbl.Font = Enum.Font.Code
infoLbl.TextSize = 11
infoLbl.TextXAlignment = Enum.TextXAlignment.Left
infoLbl.Text = "TARGET: " .. player.Name
infoLbl.Parent = main

speedBtn.MouseButton1Click:Connect(function()
    local ok, err = pcall(function()
        if isfile and isfile("RiF Hub/speed.lua") then
            loadstring(readfile("RiF Hub/speed.lua"))()
            speedBtn.Text = "[ ACTIVE ] SPEED SLIDER"
            speedBtn.TextColor3 = Color3.fromRGB(0, 255, 170)
        else
            speedBtn.Text = "[ ERR ] speed.lua MISSING"
        end
    end)
    if not ok then
        warn("RiF Hub Error:", err)
    end
end)
