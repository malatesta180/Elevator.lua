-- Script para Tycoon Youtuber Elevator (Servidor)
-- Colócalo en ServerScriptService

local Players = game:GetService("Players")

-- Configuración
local MULTIPLICADOR = 10 -- Cambia este número para multiplicar las ganancias
local AUTO_COLECTA_INTERVALO = 1 -- segundos entre auto-colecta
local AUTO_EDIT_INTERVALO = 2 -- segundos entre auto-edit

-- Función: Auto recolección de dinero
local function autoCollect(player)
	while true do
		task.wait(AUTO_COLECTA_INTERVALO)
		if player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Dinero") then
			local stats = player.leaderstats.Dinero
			local cantidad = 100 * MULTIPLICADOR -- Aquí ajusta la ganancia base
			stats.Value += cantidad
		end
	end
end

-- Función: Auto edición de vídeos
local function autoEdit(player)
	while true do
		task.wait(AUTO_EDIT_INTERVALO)
		if player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Suscriptores") then
			local subs = player.leaderstats.Suscriptores
			subs.Value += 50 * MULTIPLICADOR -- Ganancia extra al editar
		end
	end
end

-- Cuando entra un jugador, empieza el autofarm
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		task.spawn(function()
			autoCollect(player)
		end)
		task.spawn(function()
			autoEdit(player)
		end)
	end)
end)
