local utils = require("utils")

local actions = {}

actions.list = {}

---
---Cria uma lista de açoes que é armazenada internamente
---
function actions.build()
    -- Reset list
    actions.list = {}

    -- Atacar com espada
    local swordAttack = {
        description = "Atacar com espada.",
        requirement = nil,

        execute = function(playerData, creatureData)
            -- 1. Definir chance de sucesso
            local sucessChance = creatureData.speed == 0 and 1 or playerData.speed / creatureData.speed
            local sucess = math.random() <= sucessChance

            -- 2. Calcular dano
            local rawDamage = playerData.attack - math.random() * creatureData.defense
            local damage = math.max(1, math.ceil(rawDamage))

            -- 3. Aprensetar resultado com print
            if sucess then
                 -- 3. Aplicar o dano em caso de sucesso
                creatureData.health = creatureData.health - damage

                -- 4. Aprensetar resultado com print
                print(string.format("%s atacou a criatura e deu %s pontos de dano", playerData.name, damage))
                local healthRate = math.floor((creatureData.health / creatureData.maxHealth) * 10)
                print(string.format("%s: %s", creatureData.name, utils.getProgressBar(healthRate)))
            else
                print("Seu ataque falhou")
            end
        end
    }

    -- Usar poçao de regenraçao
    local regenPotion = {
        description = "Tomar uma poçao de regeneraçao.",
        requirement = function(playerData, creatureData)
            return playerData.potions >= 1
        end,
        execute = function(playerData, creatureData)
            -- Tirar poçao do inventario
            playerData.potions = playerData.potions - 1

            -- Recuperar vida
            local regenPoints = 10
            playerData.health = math.min(playerData.maxHealth, playerData.health + regenPoints)
            print(string.format("%s usou uma poçao e recuperou alguns pontos de vida.", playerData.name))
        end
    }
    -- Populate list
    actions.list[#actions.list + 1] = swordAttack
    actions.list[#actions.list + 1] = regenPotion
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