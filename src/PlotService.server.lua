local Players = game:GetService("Players")
local plots = workspace:WaitForChild("StudHub"):WaitForChild("Plots"):GetChildren()
table.sort(plots, function(a,b) return a.Name < b.Name end)
local owned = {}

local function setSign(plot, text)
    local face = plot:WaitForChild("OwnerSign"):WaitForChild("Face")
    face.OwnerText.Text = text
    face.Highlight.Text = text
end

local function assign(player)
    if owned[player] then return end
    for _, plot in ipairs(plots) do
        if not plot:GetAttribute("OwnerUserId") then
            plot:SetAttribute("OwnerUserId", player.UserId)
            owned[player] = plot
            player:SetAttribute("PlotId", plot.Name)
            setSign(plot, player.Name)
            return
        end
    end
end

local function release(player)
    local plot = owned[player]
    if not plot then return end
    plot:SetAttribute("OwnerUserId", nil)
    owned[player] = nil
    setSign(plot, "LEDIG")
    -- Give a freed plot to a waiting player, if there is one.
    for _, other in ipairs(Players:GetPlayers()) do
        if other ~= player and not owned[other] then
            assign(other)
            break
        end
    end
end

Players.PlayerAdded:Connect(assign)
Players.PlayerRemoving:Connect(release)
for _, player in ipairs(Players:GetPlayers()) do assign(player) end
