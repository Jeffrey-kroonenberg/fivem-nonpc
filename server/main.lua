local playerCount = 0
local currentDensity = {1.0, 1.0, 1.0}

-- Update player count and notify clients
local function updatePlayerCount()
    local newCount = #GetPlayers()
    if newCount ~= playerCount then
        playerCount = newCount
        currentDensity = getDensityForPlayerCount(playerCount)
        
        if Config.Debug then
            print(string.format("[NPC System] Players: %d, Density: Peds: %.2f, Vehicles: %.2f, Parked: %.2f", 
                playerCount, currentDensity[1], currentDensity[2], currentDensity[3]))
        end
        
        -- Notify all clients about the new density
        TriggerClientEvent('npc:updateDensity', -1, currentDensity)
    end
end

-- Get density settings for current player count
function getDensityForPlayerCount(count)
    local bestMatch = {1.0, 1.0, 1.0}
    
    for playerThreshold, density in pairs(Config.NPCDensity) do
        if count >= playerThreshold then
            bestMatch = density
        else
            break
        end
    end
    
    return bestMatch
end

-- Start the update loop
CreateThread(function()
    while true do
        updatePlayerCount()
        Wait(Config.UpdateInterval)
    end
end)

-- Event when player joins
AddEventHandler('playerConnecting', function()
    Wait(1000) -- Wait for player to fully connect
    updatePlayerCount()
end)

-- Event when player disconnects
AddEventHandler('playerDropped', function()
    Wait(1000) -- Wait for player to fully disconnect
    updatePlayerCount()
end)

-- Command to manually check current status
RegisterCommand('npcinfo', function(source, args, rawCommand)
    local player = source
    if player == 0 then -- Console
        print(string.format("[NPC System] Current Status - Players: %d, Density: Peds: %.2f, Vehicles: %.2f, Parked: %.2f", 
            playerCount, currentDensity[1], currentDensity[2], currentDensity[3]))
    else
        TriggerClientEvent('chat:addMessage', player, {
            color = {255, 255, 0},
            multiline = true,
            args = {"NPC System", string.format("Players: %d, Density: Peds: %.2f, Vehicles: %.2f, Parked: %.2f", 
                playerCount, currentDensity[1], currentDensity[2], currentDensity[3])}
        })
    end
end, false)
