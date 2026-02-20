local utils = require("utils")

local actions = {}

actions.list = {}

---
---Cria uma lista de açoes que é armazenada internamente
---
function actions.build()
    -- Reset list
    actions.list = {}

    -- Atacar
    local bordyAttack = {
        description = "Atacar com corpo.",
        requirement = nil,

        execute = function(playerData, creatureData)
            -- 1. Definir chance de sucesso
            local sucessChance = creatureData.speed / (creatureData.speed + playerData.speed)
            local sucess = math.random() <= sucessChance

            -- 2. Calcular dano
            local rawDamage = creatureData.attack - math.random() * playerData.defense
            local damage = math.max(1, math.ceil(rawDamage))

            -- 3. Aprensetar resultado com print
            if sucess then
                 -- 3. Aplicar o dano em caso de sucesso
                playerData.health = playerData.health - damage

                -- 4. Aprensetar resultado com print
                print(string.format("%s atacou %s e deu %d pontos de dano", creatureData.name, playerData.name, damage))
                local healthRate = math.floor((playerData.health / playerData.maxHealth) * 10)
                print(string.format("%s: %s", playerData.name, utils.getProgressBar(healthRate)))
            else
                print(string.format("%s errou o golpe.", creatureData.name))
            end
        end
    }

    -- Usar poçao de regenraçao
    local sonarAttack = {
        description = "Ataque sonar",
        requirement = nil,
        execute = function(playerData, creatureData)

            -- 2. Calcular dano
            local rawDamage = creatureData.attack - math.random() * playerData.defense
            local damage = math.max(1, math.ceil(rawDamage * 0.3))

            -- 3. Aplicar o dano
            playerData.health = playerData.health - damage

            -- 4. Aprensetar resultado com print
            print(string.format("%s usou um sonar e deu %d pontos de dano", creatureData.name, damage))
            local healthRate = math.floor((playerData.health / playerData.maxHealth) * 10)
            print(string.format("%s: %s", playerData.name, utils.getProgressBar(healthRate)))
        end
    }

    local waitAction = {
        description = "Aguardar",
        requirement = nil,
        execute = function(playerData, creatureData)
            print(string.format("%s decidiu aguardar.", creatureData.name))
        end
    }
    -- Populate list
    actions.list[#actions.list + 1] = bordyAttack
    actions.list[#actions.list + 1] = sonarAttack
    actions.list[#actions.list + 1] = waitAction
end

---
---Retorna uma lita de açoes validas
---@param playerData table Definiçao do jogador
---@param creatureData table Definiçao da criatura
---@return table
function actions.getValidActions(playerData, creatureData)
    local validActions = {}
    for _, action in pairs(actions.list) do
        local requirement = action.requirement
        local isValid = requirement == nil or requirement(playerData, creatureData)
        if isValid then
            validActions[#validActions + 1] = action
        end
    end
    return validActions
end


return actions