local currentDensity = {1.0, 1.0, 1.0}
local isInitialized = false

-- Initialize the NPC system
local function initializeNPCSystem()
    if isInitialized then return end
    
    -- Set initial density
    SetPedDensityMultiplierThisFrame(currentDensity[1])
    SetVehicleDensityMultiplierThisFrame(currentDensity[2])
    SetParkedVehicleDensityMultiplierThisFrame(currentDensity[3])
    
    -- Disable random vehicle spawning
    SetRandomVehicleDensityMultiplierThisFrame(0.0)
    
    -- Disable random ped spawning
    SetRandomPedDensityMultiplierThisFrame(0.0)
    
    isInitialized = true
    
    if Config.Debug then
        print("[NPC Client] System initialized")
    end
end

-- Update NPC density based on server data
RegisterNetEvent('npc:updateDensity')
AddEventHandler('npc:updateDensity', function(density)
    currentDensity = density
    
    if Config.Debug then
        print(string.format("[NPC Client] Density updated - Peds: %.2f, Vehicles: %.2f, Parked: %.2f", 
            density[1], density[2], density[3]))
    end
end)

-- Main loop to apply density settings
CreateThread(function()
    while true do
        if Config.EnableDynamicNPCs then
            SetPedDensityMultiplierThisFrame(currentDensity[1])
        end
        
        if Config.EnableDynamicVehicles then
            SetVehicleDensityMultiplierThisFrame(currentDensity[2])
        end
        
        if Config.EnableDynamicParkedVehicles then
            SetParkedVehicleDensityMultiplierThisFrame(currentDensity[3])
        end
        
        -- Always keep random spawning disabled
        SetRandomVehicleDensityMultiplierThisFrame(0.0)
        SetRandomPedDensityMultiplierThisFrame(0.0)
        
        Wait(0)
    end
end)

-- Initialize when player spawns
AddEventHandler('playerSpawned', function()
    Wait(2000) -- Wait for everything to load
    initializeNPCSystem()
end)

-- Initialize when resource starts
AddEventHandler('onResourceStart', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        Wait(1000)
        initializeNPCSystem()
    end
end)

-- Command to check current density on client
RegisterCommand('npcdensity', function()
    TriggerEvent('chat:addMessage', {
        color = {0, 255, 255},
        multiline = true,
        args = {"NPC System", string.format("Current Density - Peds: %.2f, Vehicles: %.2f, Parked: %.2f", 
            currentDensity[1], currentDensity[2], currentDensity[3])}
    })
end, false)
