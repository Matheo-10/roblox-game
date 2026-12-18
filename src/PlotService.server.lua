-- Assign one available plot per player. Ownership lasts for this server session.
local Players = game:GetService("Players")
local plots = workspace:WaitForChild("Hub"):WaitForChild("Plots"):GetChildren()
table.sort(plots, function(a, b) return a.Name < b.Name end)

local owned = {}

local function setSign(plot, text)
    plot.OwnerSign.Face.Label.Text = text
end

local function assign(player)
    if owned[player] then return end
    for _, plot in ipairs(plots) do
        if not plot:GetAttribute("OwnerUserId") then
            plot:SetAttribute("OwnerUserId", player.UserId)
            owned[player] = plot
            setSign(plot, player.Name .. "'s PLOT")
            player:SetAttribute("PlotId", plot.Name)
            return
        end
    end
end

local function release(player)
    local plot = owned[player]
    if not plot then return end
    plot:SetAttribute("OwnerUserId", nil)
    setSign(plot, "PLOT " .. string.sub(plot.Name, -2))
    owned[player] = nil
end

Players.PlayerAdded:Connect(assign)
Players.PlayerRemoving:Connect(release)
for _, player in ipairs(Players:GetPlayers()) do assign(player) end
