--!strict
--[[
HorizonUI — Open-Source Dark Modern UI & 3D Viewport Library for Roblox
License: MIT
]]

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local HorizonUI = {}

export type PanelConfig = {
Name: string?,
Size: UDim2,
Position: UDim2,
AnchorPoint: Vector2?,
CornerRadius: number?,
AccentColor: Color3?,
Parent: Instance,
}

-- 1. Cria painel flat moderno sem molduras pesadas
function HorizonUI.CreatePanel(config: PanelConfig): Frame
local frame = Instance.new("Frame")
frame.Name = config.Name or "HorizonPanel"
frame.Size = config.Size
frame.Position = config.Position
frame.AnchorPoint = config.AnchorPoint or Vector2.new(0.5, 0.5)
frame.BackgroundColor3 = Color3.fromRGB(14, 16, 24)
frame.BackgroundTransparency = 0.12
frame.BorderSizePixel = 0

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, config.CornerRadius or 12)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Thickness = 1
stroke.Color = config.AccentColor or Color3.fromRGB(255, 255, 255)
stroke.Transparency = config.AccentColor and 0.35 or 0.85
stroke.Parent = frame

frame.Parent = config.Parent
return frame
end

-- 2. Mobile Safe-Zone: Posiciona botoes de acao sem tampar o botao de pulo (140x140px)
function HorizonUI.ApplyMobileSafePosition(button: GuiObject, slotIndex: number)
local angle = math.rad(110 + (slotIndex - 1) * 32)
local radius = 175
local offsetX = math.cos(angle) * radius - 75
local offsetY = -math.sin(angle) * radius - 75
button.AnchorPoint = Vector2.new(0.5, 0.5)
button.Position = UDim2.new(1, offsetX, 1, offsetY)
end

-- 3. ViewportFrame 3D automatico com rotacao suave
function HorizonUI.Create3DPreview(parent: Instance, targetModel: Instance, rotateSpeed: number?): (ViewportFrame, RBXScriptConnection)
local viewport = Instance.new("ViewportFrame")
viewport.Size = UDim2.fromScale(1, 1)
viewport.BackgroundTransparency = 1
viewport.Ambient = Color3.fromRGB(180, 190, 210)
viewport.LightColor = Color3.fromRGB(255, 245, 230)
viewport.LightDirection = Vector3.new(-1, -2, -1)
viewport.Parent = parent

local worldModel = Instance.new("WorldModel")
worldModel.Parent = viewport

local clone = targetModel:Clone()
clone.Parent = worldModel

local cf, size
if clone:IsA("Model") then
cf, size = clone:GetBoundingBox()
elseif clone:IsA("BasePart") then
cf, size = clone.CFrame, clone.Size
else
cf, size = CFrame.new(), Vector3.new(4, 4, 4)
end

local maxDim = math.max(size.X, size.Y, size.Z)
local cam = Instance.new("Camera")
cam.FieldOfView = 45
cam.CFrame = CFrame.lookAt(cf.Position + Vector3.new(0, maxDim * 0.25, maxDim * 1.75), cf.Position)
cam.Parent = viewport
viewport.CurrentCamera = cam

local speed = rotateSpeed or 35
local angle = 0
local conn = RunService.RenderStepped:Connect(function(dt)
angle += math.rad(speed) * dt
if clone:IsA("Model") then
clone:PivotTo(CFrame.new(cf.Position) * CFrame.Angles(0, angle, 0))
elseif clone:IsA("BasePart") then
clone.CFrame = CFrame.new(cf.Position) * CFrame.Angles(0, angle, 0)
end
end)

return viewport, conn
end

-- 4. Efeito Typewriter para caixas de dialogo
function HorizonUI.TypewriteText(label: TextLabel, fullText: string, charsPerSecond: number?)
local delayTime = 1 / (charsPerSecond or 45)
label.Text = ""
task.spawn(function()
for i = 1, #fullText do
if not label.Parent then break end
label.Text = string.sub(fullText, 1, i)
task.wait(delayTime)
end
end)
end

-- 5. Transicao suave de abertura/fechamento de modal
function HorizonUI.ToggleModal(modal: GuiObject, isOpen: boolean)
local scale = modal:FindFirstChildOfClass("UIScale")
if not scale then
scale = Instance.new("UIScale")
scale.Parent = modal
end

if isOpen then
modal.Visible = true
scale.Scale = 0.88
TweenService:Create(scale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
else
local tween = TweenService:Create(scale, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.9 })
tween:Play()
tween.Completed:Once(function()
modal.Visible = false
end)
end
end

return HorizonUI
