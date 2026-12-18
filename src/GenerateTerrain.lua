-- Run in the Studio Command Bar in Edit mode to recreate the hub terrain.
-- This replaces the terrain and the previous Color Stud Hub objects.
local workspace = game:GetService("Workspace")
local terrain = workspace.Terrain
for _, name in ipairs({"Hub", "HubSpawn"}) do
    local object = workspace:FindFirstChild(name)
    if object then object:Destroy() end
end
local oldService = game:GetService("ServerScriptService"):FindFirstChild("PlotService")
if oldService then oldService:Destroy() end
terrain:Clear()

terrain:SetMaterialColor(Enum.Material.Grass, Color3.fromRGB(70, 122, 43))
terrain:SetMaterialColor(Enum.Material.Ground, Color3.fromRGB(132, 88, 52))
terrain:SetMaterialColor(Enum.Material.Mud, Color3.fromRGB(98, 65, 42))
terrain.Decoration = true
terrain.GrassLength = 1

-- A broad, mostly level center with rounded, uneven earth banks.
local function edgeDistance(x, z)
    local qx = math.abs(x) - 72
    local qz = math.abs(z) - 104
    return 24 - (math.sqrt(math.max(qx, 0)^2 + math.max(qz, 0)^2)
        + math.min(math.max(qx, qz), 0))
end

for x = -92, 92, 8 do
    for z = -124, 124, 8 do
        local distance = edgeDistance(x, z) + math.noise(x / 22, z / 22, 3) * 5
        if distance > 0 then
            local variation = math.noise(x / 48, z / 48, 8)
            local top = 0
            if distance < 8 then
                top = -4
            elseif distance < 20 then
                top = 0
            elseif variation > 0.28 then
                top = 4
            end
            local bottom = -36
            if distance < 8 then bottom = -20
            elseif distance < 16 then bottom = -28 end
            local soilTop = top - 4
            local deepTop = math.min(soilTop - 4, bottom + 8)
            terrain:FillBlock(CFrame.new(x, (bottom + deepTop)/2, z),
                Vector3.new(8, deepTop-bottom, 8), Enum.Material.Mud)
            terrain:FillBlock(CFrame.new(x, (deepTop + soilTop)/2, z),
                Vector3.new(8, soilTop-deepTop, 8), Enum.Material.Ground)
            terrain:FillBlock(CFrame.new(x, (soilTop + top)/2, z),
                Vector3.new(8, 4, 8), Enum.Material.Grass)
        end
    end
    task.wait()
end
return "Hub terrain generated"
