--// =========================================
--// BY JINDRICK - MOBILE + PC OP MENU
--// FUNCIONES:
--// ✔ Speed Boost
--// ✔ Jump Boost
--// ✔ ESP
--// ✔ Fly
--// ✔ Infinite Jump
--// ✔ Aimbot
--// ✔ Wall Check
--// ✔ Compatible con móvil y PC
--// ✔ Botón flotante movible
--// =========================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- VARIABLES
local speedEnabled = false
local jumpEnabled = false
local espEnabled = false
local flyEnabled = false
local infiniteJump = false
local aimbotEnabled = false

local flySpeed = 45

local bodyVelocity
local bodyGyro

local espObjects = {}
local target = nil

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "BYJINDRICK"
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- BOTÓN FLOTANTE
local toggleButton = Instance.new("TextButton")
toggleButton.Parent = gui
toggleButton.Size = UDim2.new(0,70,0,70)
toggleButton.Position = UDim2.new(0,15,0.5,-35)
toggleButton.BackgroundColor3 = Color3.fromRGB(255,0,0)
toggleButton.Text = "MENU"
toggleButton.TextScaled = true
toggleButton.TextColor3 = Color3.new(1,1,1)
toggleButton.Active = true
toggleButton.Draggable = true
toggleButton.BorderSizePixel = 0

Instance.new("UICorner", toggleButton)

-- FRAME
local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,300,0,420)
frame.Position = UDim2.new(0.5,-150,0.5,-210)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.Active = true
frame.Draggable = true

Instance.new("UICorner", frame)

-- TÍTULO
local title = Instance.new("TextLabel")
title.Parent = frame
title.Size = UDim2.new(1,0,0,45)
title.BackgroundTransparency = 1
title.Text = "BY JINDRICK"
title.Font = Enum.Font.SourceSansBold
title.TextScaled = true
title.TextColor3 = Color3.new(1,1,1)

-- FUNCIÓN CREAR BOTONES
local function createButton(text, yPos, color)
local btn = Instance.new("TextButton")
btn.Parent = frame
btn.Size = UDim2.new(0.8,0,0,40)
btn.Position = UDim2.new(0.1,0,yPos,0)
btn.BackgroundColor3 = color
btn.Text = text
btn.TextScaled = true
btn.TextColor3 = Color3.new(1,1,1)
btn.BorderSizePixel = 0

Instance.new("UICorner", btn)

return btn
end

local speedBtn = createButton("Speed Boost: OFF",0.14,Color3.fromRGB(0,170,255))
local jumpBtn = createButton("Jump Boost: OFF",0.27,Color3.fromRGB(0,255,120))
local espBtn = createButton("ESP: OFF",0.40,Color3.fromRGB(255,170,0))
local flyBtn = createButton("Fly: OFF",0.53,Color3.fromRGB(170,85,255))
local infJumpBtn = createButton("Infinite Jump: OFF",0.66,Color3.fromRGB(255,85,127))
local aimBtn = createButton("Aimbot: OFF",0.79,Color3.fromRGB(255,0,0))

-- PERSONAJE
local function getCharacter()
return player.Character or player.CharacterAdded:Wait()
end

-- SPEED
speedBtn.MouseButton1Click:Connect(function()
speedEnabled = not speedEnabled

local humanoid = getCharacter():WaitForChild("Humanoid")

if speedEnabled then
humanoid.WalkSpeed = 24
speedBtn.Text = "Speed Boost: ON"
else
humanoid.WalkSpeed = 16
speedBtn.Text = "Speed Boost: OFF"
end
end)

-- JUMP
jumpBtn.MouseButton1Click:Connect(function()
jumpEnabled = not jumpEnabled

local humanoid = getCharacter():WaitForChild("Humanoid")

if jumpEnabled then
humanoid.JumpPower = 70
jumpBtn.Text = "Jump Boost: ON"
else
humanoid.JumpPower = 50
jumpBtn.Text = "Jump Boost: OFF"
end
end)

-- ESP
local function createESP(targetPlayer)
if targetPlayer == player then return end

local function applyESP(character)
if not espEnabled then return end

if espObjects[targetPlayer] then
espObjects[targetPlayer]:Destroy()
end

local highlight = Instance.new("Highlight")
highlight.FillColor = Color3.fromRGB(255,0,0)
highlight.OutlineColor = Color3.fromRGB(255,255,255)
highlight.FillTransparency = 0.5
highlight.Parent = character

espObjects[targetPlayer] = highlight
end

if targetPlayer.Character then
applyESP(targetPlayer.Character)
end

targetPlayer.CharacterAdded:Connect(function(char)
task.wait(1)
applyESP(char)
end)
end

local function removeESP()
for _,v in pairs(espObjects) do
if v then
v:Destroy()
end
end

espObjects = {}
end

espBtn.MouseButton1Click:Connect(function()
espEnabled = not espEnabled

if espEnabled then
espBtn.Text = "ESP: ON"

for _,plr in pairs(Players:GetPlayers()) do
createESP(plr)
end
else
espBtn.Text = "ESP: OFF"
removeESP()
end
end)

Players.PlayerAdded:Connect(function(plr)
if espEnabled then
createESP(plr)
end
end)

-- FLY
local keys = {
W = false,
A = false,
S = false,
D = false
}

UIS.InputBegan:Connect(function(input,gpe)
if gpe then return end

if input.KeyCode == Enum.KeyCode.W then keys.W = true end
if input.KeyCode == Enum.KeyCode.A then keys.A = true end
if input.KeyCode == Enum.KeyCode.S then keys.S = true end
if input.KeyCode == Enum.KeyCode.D then keys.D = true end
end)

UIS.InputEnded:Connect(function(input)
if input.KeyCode == Enum.KeyCode.W then keys.W = false end
if input.KeyCode == Enum.KeyCode.A then keys.A = false end
if input.KeyCode == Enum.KeyCode.S then keys.S = false end
if input.KeyCode == Enum.KeyCode.D then keys.D = false end
end)

flyBtn.MouseButton1Click:Connect(function()
flyEnabled = not flyEnabled

local char = getCharacter()
local hrp = char:WaitForChild("HumanoidRootPart")

if flyEnabled then
flyBtn.Text = "Fly: ON"

bodyVelocity = Instance.new("BodyVelocity")
bodyVelocity.MaxForce = Vector3.new(999999,999999,999999)
bodyVelocity.Velocity = Vector3.zero
bodyVelocity.Parent = hrp

bodyGyro = Instance.new("BodyGyro")
bodyGyro.MaxTorque = Vector3.new(999999,999999,999999)
bodyGyro.CFrame = hrp.CFrame
bodyGyro.Parent = hrp

else
flyBtn.Text = "Fly: OFF"

if bodyVelocity then bodyVelocity:Destroy() end
if bodyGyro then bodyGyro:Destroy() end
end
end)

RunService.RenderStepped:Connect(function()
if flyEnabled and bodyVelocity and bodyGyro then

local char = getCharacter()
local hrp = char:WaitForChild("HumanoidRootPart")
local cam = workspace.CurrentCamera

bodyGyro.CFrame = cam.CFrame

local direction = Vector3.zero

if keys.W then direction += cam.CFrame.LookVector end
if keys.S then direction -= cam.CFrame.LookVector end
if keys.A then direction -= cam.CFrame.RightVector end
if keys.D then direction += cam.CFrame.RightVector end

-- Móvil
if not UIS.KeyboardEnabled then
direction = cam.CFrame.LookVector
end

bodyVelocity.Velocity = direction * flySpeed
end
end)

-- INFINITE JUMP
infJumpBtn.MouseButton1Click:Connect(function()
infiniteJump = not infiniteJump

if infiniteJump then
infJumpBtn.Text = "Infinite Jump: ON"
else
infJumpBtn.Text = "Infinite Jump: OFF"
end
end)

UIS.JumpRequest:Connect(function()
if infiniteJump then
local humanoid = getCharacter():FindFirstChildOfClass("Humanoid")

if humanoid then
humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
end
end
end)

-- AIMBOT

local function wallCheck(targetPlayer)

local character = targetPlayer.Character
local myCharacter = getCharacter()

if not character or not myCharacter then
return false
end

local targetHead = character:FindFirstChild("Head")
local myHead = myCharacter:FindFirstChild("Head")

if not targetHead or not myHead then
return false
end

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Blacklist
rayParams.FilterDescendantsInstances = {
myCharacter,
character
}

local direction = targetHead.Position - myHead.Position

local result = workspace:Raycast(
myHead.Position,
direction,
rayParams
)

if result then
return false
end

return true
end

local function getClosestPlayer()

local closest = nil
local shortestDistance = math.huge

for _,plr in pairs(Players:GetPlayers()) do

if plr ~= player
and plr.Character
and plr.Character:FindFirstChild("HumanoidRootPart") then

local humanoid = plr.Character:FindFirstChild("Humanoid")

if humanoid and humanoid.Health > 0 then

local distance = (
plr.Character.HumanoidRootPart.Position -
getCharacter().HumanoidRootPart.Position
).Magnitude

if distance < shortestDistance then
shortestDistance = distance
closest = plr
end
end
end
end

return closest
end

aimBtn.MouseButton1Click:Connect(function()

aimbotEnabled = not aimbotEnabled

if aimbotEnabled then
aimBtn.Text = "Aimbot: ON"
else
aimBtn.Text = "Aimbot: OFF"
target = nil
end
end)

RunService.RenderStepped:Connect(function()

if aimbotEnabled then

target = getClosestPlayer()

if target
and target.Character
and target.Character:FindFirstChild("Head")
and wallCheck(target) then

local camera = workspace.CurrentCamera

camera.CFrame = CFrame.new(
camera.CFrame.Position,
target.Character.Head.Position
)
end
end
end)

-- ABRIR/CERRAR MENÚ
toggleButton.MouseButton1Click:Connect(function()
frame.Visible = not frame.Visible
end)

-- REAPLICAR AL RESPAWN
player.CharacterAdded:Connect(function(char)

local humanoid = char:WaitForChild("Humanoid")

if speedEnabled then
humanoid.WalkSpeed = 24
end

if jumpEnabled then
humanoid.JumpPower = 70
end
end)
-- =========================================
-- HITBOX EXPANDER
-- Añádelo DEBAJO del código del AIMBOT
-- =========================================

local hitboxEnabled = false
local hitboxSize = 8

-- BOTÓN HITBOX
local hitboxBtn = createButton("Hitbox Expander: OFF",0.92,Color3.fromRGB(255,85,0))

-- AGRANDAR MENÚ
frame.Size = UDim2.new(0,300,0,470)

-- FUNCIÓN HITBOX
local function applyHitbox(playerTarget)

if playerTarget == player then
return
end

local function expand(character)

if not hitboxEnabled then
return
end

local hrp = character:FindFirstChild("HumanoidRootPart")

if hrp then
hrp.Size = Vector3.new(hitboxSize, hitboxSize, hitboxSize)
hrp.Transparency = 0.5
hrp.BrickColor = BrickColor.new("Really red")
hrp.Material = Enum.Material.Neon
hrp.CanCollide = false
end
end

if playerTarget.Character then
expand(playerTarget.Character)
end

playerTarget.CharacterAdded:Connect(function(char)
task.wait(1)
expand(char)
end)
end

local function resetHitbox()

for _,plr in pairs(Players:GetPlayers()) do

if plr ~= player
and plr.Character
and plr.Character:FindFirstChild("HumanoidRootPart") then

local hrp = plr.Character.HumanoidRootPart

hrp.Size = Vector3.new(2,2,1)
hrp.Transparency = 1
hrp.Material = Enum.Material.Plastic
hrp.CanCollide = false
end
end
end

-- BOTÓN
hitboxBtn.MouseButton1Click:Connect(function()

hitboxEnabled = not hitboxEnabled

if hitboxEnabled then

hitboxBtn.Text = "Hitbox Expander: ON"

for _,plr in pairs(Players:GetPlayers()) do
applyHitbox(plr)
end

else

hitboxBtn.Text = "Hitbox Expander: OFF"

resetHitbox()
end
end)

-- NUEVOS JUGADORES
Players.PlayerAdded:Connect(function(plr)

if hitboxEnabled then
applyHitbox(plr)
end
end)
