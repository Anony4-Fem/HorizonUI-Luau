--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HorizonUI = require(ReplicatedStorage:WaitForChild("HorizonUI"))

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "HorizonUIDemo"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local dialoguePanel = HorizonUI.CreatePanel({
Name = "DialogueBox",
Size = UDim2.fromOffset(520, 150),
Position = UDim2.new(0.5, 0, 0.85, 0),
AccentColor = Color3.fromRGB(212, 175, 55),
Parent = gui,
})

local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.new(1, -32, 1, -24)
textLabel.Position = UDim2.fromOffset(16, 12)
textLabel.BackgroundTransparency = 1
textLabel.TextColor3 = Color3.fromRGB(240, 244, 255)
textLabel.TextWrapped = true
textLabel.TextXAlignment = Enum.TextXAlignment.Left
textLabel.TextYAlignment = Enum.TextYAlignment.Top
textLabel.Font = Enum.Font.GothamMedium
textLabel.TextSize = 16
textLabel.Parent = dialoguePanel

HorizonUI.ToggleModal(dialoguePanel, true)
HorizonUI.TypewriteText(textLabel, "Welcome aboard! Ready to chart the open seas and test your skills?", 50)
