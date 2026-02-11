-- Script simples para debug
print("[DEBUG] Script carregado!")

local Players = game:GetService("Players")
local player = Players.LocalPlayer

print("[DEBUG] Player encontrado:", player.Name)

-- Procura por qualquer botão na tela
local gui = player:WaitForChild("PlayerGui")
print("[DEBUG] PlayerGui encontrado")

-- Lista TODOS os botões que encontrar
for _, descendant in pairs(gui:GetDescendants()) do
    if descendant:IsA("TextButton") or descendant:IsA("ImageButton") then
        print("[DEBUG] Botão encontrado:", descendant.Name, "-", descendant.Text)
    end
end

print("[DEBUG] Fim da busca")
