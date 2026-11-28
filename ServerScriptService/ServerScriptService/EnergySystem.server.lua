
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ENERGY_PER_CLICK = 1

local clickEvent = Instance.new("RemoteEvent")
clickEvent.Name = "CollectEnergy"
clickEvent.Parent = ReplicatedStorage

local cooldowns = {}

Players.PlayerAdded:Connect(function(player)

    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player

    local energy = Instance.new("IntValue")
    energy.Name = "Energy"
    energy.Value = 0
    energy.Parent = leaderstats

end)

clickEvent.OnServerEvent:Connect(function(player)

    local now = os.clock()

    if cooldowns[player] and now - cooldowns[player] < 0.1 then
        return
    end

    cooldowns[player] = now

    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then return end

    local energy = leaderstats:FindFirstChild("Energy")
    if not energy then return end

    energy.Value = energy.Value + ENERGY_PER_CLICK

end)

Players.PlayerRemoving:Connect(function(player)
    cooldowns[player] = nil
end)
