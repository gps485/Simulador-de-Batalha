-- Dependencies
local utils = require("utils")
local player = require("player.player")
local playerActions = require("player.actions")
local colossus = require("colossus.colossus")
local colossusActions = require("colossus.actions")

utils.enableUtf8()

utils.printHeader()
utils.personages()
local select = tonumber(utils.ask())

local boss = colossus
local bossActions = colossusActions

utils.printCreature(boss)

playerActions.build()
bossActions.build()

-- Começar o loop de batalhas
while true do

    print()
    print(string.format("Qual sera a proxima açao de %s?", player[select].name))
    local validPlayerActions = playerActions.getValidActions(player[select], boss)
    for i, action in pairs(validPlayerActions) do
        print(string.format("%d. %s", i, action.description))
    end

    local chosenIndex = tonumber(utils.ask())
    local chosenAction = validPlayerActions[chosenIndex]
    local isActionValid = chosenAction ~= nil

    if isActionValid then
        chosenAction.execute(player[select], boss)
    else
        print(string.format("Sua escola é invalida, %s perdeu a vez.", player[select].name))
    end

    if boss.health <= 0 then
        break
    end

    print()
    local validBossActions = bossActions.getValidActions(player[select], boss)
    local bossAction = validBossActions[math.random(#validBossActions)]
    bossAction.execute(player[select], boss)

    if player[select].health <= 0 then
        break
    end
end

-- Processar informaçoes de vitoria/derrota
if player[select].health <= 0 then
    print()
    print("-----------------------------------------------------------------------------------")
    print()
    print(string.format("%s nao foi capaz de vencer %s", player[select].name, boss.name))
    print("Quem sabe na proxima vez...")
    print()
elseif boss.health <= 0 then
    print()
    print("-----------------------------------------------------------------------------------")
    print()
    print(string.format("%s prevaleceu e venceu %s", player[select].name, boss.name))
    print("Parabéns")
    print()
end
