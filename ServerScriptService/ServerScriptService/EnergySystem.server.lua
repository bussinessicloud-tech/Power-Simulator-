
local Players = game:GetService("Players")

local ENERGY_PER_CLICK = 1

local function setupPlayer(player)
    local leaderstats = player:WaitForChild("leaderstats")

    local energy = leaderstats:WaitForChild("Energy")

    local clickEvent = Instance.new("RemoteEvent")
    clickEvent.Name = "CollectEnergy"
    clickEvent.Parent = player

    clickEvent.OnServerEvent:Connect(function()
        energy.Value = energy.Value + ENERGY_PER_CLICK
    end)
end

Players.PlayerAdded:Connect(setupPlayer)
