Config = {}

-- NPC Density Settings based on player count
Config.NPCDensity = {
    -- Format: [player_count] = {ped_density, vehicle_density, parked_vehicle_density}
    [1] = {0.95, 0.95, 0.95},    -- 1 player: 95% NPCs and vehicles
    [5] = {0.85, 0.85, 0.85},    -- 5 players: 85% NPCs and vehicles
    [10] = {0.70, 0.70, 0.70},   -- 10 players: 70% NPCs and vehicles
    [20] = {0.50, 0.50, 0.50},   -- 20 players: 50% NPCs and vehicles
    [30] = {0.30, 0.30, 0.30},   -- 30 players: 30% NPCs and vehicles
    [40] = {0.20, 0.20, 0.20},   -- 40 players: 20% NPCs and vehicles
    [50] = {0.10, 0.10, 0.10},   -- 50 players: 10% NPCs and vehicles
    [60] = {0.05, 0.05, 0.05},   -- 60+ players: 5% NPCs and vehicles
}

-- Update interval in milliseconds
Config.UpdateInterval = 5000

-- Enable/disable features
Config.EnableDynamicNPCs = true
Config.EnableDynamicVehicles = true
Config.EnableDynamicParkedVehicles = true

-- Debug mode
Config.Debug = false
