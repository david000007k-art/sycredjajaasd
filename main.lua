-- Servicios
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")

-- Jugador local
local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- Estado del triggerbot
local triggerBotEnabled = false

-- FUNCIÓN DE DISPARO
local function shoot()
    local pos = UserInputService:GetMouseLocation()
    VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 0)
    VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 0)
end

-- TOGGLE
local function toggleTriggerBot()
    triggerBotEnabled = not triggerBotEnabled
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end

    if input.KeyCode == Enum.KeyCode.C then
        toggleTriggerBot()
        print("[TriggerBot] Estado: " .. (triggerBotEnabled and "ON" or "OFF"))
    end
end)

RunService.RenderStepped:Connect(function()
    if not triggerBotEnabled then return end

    local target = mouse.Target
    if not target then return end

    local character = target:FindFirstAncestorOfClass("Model")
    if not character then return end

    local targetPlayer = Players:GetPlayerFromCharacter(character)
    if not targetPlayer or targetPlayer == player then return end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.Health <= 0 then return end

    shoot()
end)
