-- Run after GenerateTerrain.lua in Studio Edit mode.
local workspace = game:GetService("Workspace")
local terrain = workspace.Terrain
local previous = workspace:FindFirstChild("TerrainStudFinish")
if previous then previous:Destroy() end

-- Level the interior for future building. Keep the grassy banks intact.
local center = Vector3.new(0, 0, 0)
terrain:FillBlock(CFrame.new(center + Vector3.new(0, 8, 0)),
    Vector3.new(144, 16, 208), Enum.Material.Air)
local green = Color3.fromRGB(64, 112, 38)
terrain:SetMaterialColor(Enum.Material.LeafyGrass, green)
terrain:FillBlock(CFrame.new(0, -2, 0), Vector3.new(144, 4, 208), Enum.Material.LeafyGrass)

local folder = Instance.new("Folder")
folder.Name = "TerrainStudFinish"
folder.Parent = workspace
for x = -64, 64, 16 do
    for z = -96, 96, 16 do
        local tile = Instance.new("Part")
        tile.Name = "StudGround"
        tile.Anchored = true
        tile.Size = Vector3.new(16, 0.4, 16)
        tile.Position = Vector3.new(x, 2.05, z)
        tile.Material = Enum.Material.Plastic
        tile.Color = green
        tile.TopSurface = Enum.SurfaceType.Studs
        tile.BottomSurface = Enum.SurfaceType.Smooth
        tile.Parent = folder
    end
end
return #folder:GetChildren()
