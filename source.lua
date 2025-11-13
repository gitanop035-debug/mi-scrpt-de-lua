-- Script para aumentar velocidad y salto al tocar un botón verde

local boton = script.Parent
local velocidadExtra = 50 -- Velocidad adicional
local saltoExtra = 100   -- Altura de salto adicional

-- Tabla para guardar los jugadores que están activos
local jugadoresActivos = {}

local function activarPoder(jugador)
    if jugador and jugador.Character and jugador.Character:FindFirstChild("Humanoid") then
        local humanoid = jugador.Character.Humanoid
        -- Guardar valores originales si no están guardados
        if not jugadoresActivos[jugador.UserId] then
            jugadoresActivos[jugador.UserId] = {WalkSpeed = humanoid.WalkSpeed, JumpPower = humanoid.JumpPower}
        end
        -- Aumentar velocidad y salto
        humanoid.WalkSpeed = humanoid.WalkSpeed + velocidadExtra
        humanoid.JumpPower = humanoid.JumpPower + saltoExtra
    end
end

local function desactivarPoder(jugador)
    if jugador and jugador.Character and jugador.Character:FindFirstChild("Humanoid") then
        local humanoid = jugador.Character.Humanoid
        -- Restaurar valores originales
        if jugadoresActivos[jugador.UserId] then
            humanoid.WalkSpeed = jugadoresActivos[jugador.UserId].WalkSpeed
            humanoid.JumpPower = jugadoresActivos[jugador.UserId].JumpPower
            jugadoresActivos[jugador.UserId] = nil
        end
    end
end

-- Detectar cuando alguien toca el botón
boton.Touched:Connect(function(hit)
    local jugador = game.Players:GetPlayerFromCharacter(hit.Parent)
    if jugador then
        if not jugadoresActivos[jugador.UserId] then
            activarPoder(jugador)
        else
            desactivarPoder(jugador)
        end
    end
end)
