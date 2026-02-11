-- Script para construir base da fogueira automático - 99 Noites na Floresta
-- Para usar com Delta executor no Roblox

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()
local character = player.Character or player.CharacterAdded:Wait()

-- Configurações
local HOTKEY = Enum.KeyCode.F -- Tecla para ativar/desativar
local BUILD_SPEED = 0.5 -- Velocidade de construção (em segundos)
local isActive = false

-- Função para encontrar o botão de construção
local function findBuildButton()
    local gui = player:WaitForChild("PlayerGui")
    -- Procura pelo botão na interface do jogo
    for _, descendant in pairs(gui:GetDescendants()) do
        if descendant:IsA("TextButton") or descendant:IsA("ImageButton") then
            if string.find(descendant.Name:lower(), "build") or 
               string.find(descendant.Text:lower(), "construir") or
               string.find(descendant.Text:lower(), "build") then
                return descendant
            end
        end
    end
    return nil
end

-- Função para clicar no botão
local function clickButton(button)
    if button and button.Visible then
        local oldPosition = mouse.Target
        button:FireSignal("Activated")
        -- Alternativa: simular clique
        game:GetService("VirtualUser"):ClickButton1(button.AbsolutePosition + button.AbsoluteSize/2)
    end
end

-- Função principal de construção
local function buildCampfireBase()
    print("[Campfire Builder] Iniciando construção da base da fogueira...")
    
    while isActive do
        local buildButton = findBuildButton()
        
        if buildButton then
            clickButton(buildButton)
            print("[Campfire Builder] Clicando no botão de construção...")
            wait(BUILD_SPEED)
        else
            print("[Campfire Builder] Botão não encontrado!")
            wait(1)
        end
    end
end

-- Hotkey para ativar/desativar
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == HOTKEY then
        isActive = not isActive
        print("[Campfire Builder] Status: " .. (isActive and "ATIVADO" or "DESATIVADO"))
        
        if isActive then
            buildCampfireBase()
        end
    end
end)

print("[Campfire Builder] Script carregado!")
print("[Campfire Builder] Pressione " .. tostring(HOTKEY) .. " para ativar/desativar")
