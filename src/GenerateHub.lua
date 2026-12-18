-- Run in Studio Edit mode to replace the previous hub.
local ws = game:GetService("Workspace")
local terrain = ws.Terrain
for _, name in ipairs({"TerrainStudFinish", "Hub", "HubSpawn", "StudHub", "HubSpawnLocation"}) do
    local old = ws:FindFirstChild(name)
    if old then old:Destroy() end
end
local oldScript = game:GetService("ServerScriptService"):FindFirstChild("PlotService")
if oldScript then oldScript:Destroy() end
terrain:Clear()

local hub = Instance.new("Model")
hub.Name = "StudHub"
hub.Parent = ws
local function group(name, parent)
    local f = Instance.new("Folder")
    f.Name = name
    f.Parent = parent
    return f
end
local function block(parent, name, cf, size, color, studs, material)
    local p = Instance.new("Part")
    p.Name = name
    p.Anchored = true
    p.Size = size
    p.CFrame = cf
    p.Color = color
    p.Material = material or Enum.Material.Plastic
    p.TopSurface = studs and Enum.SurfaceType.Studs or Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    p.FrontSurface = studs and Enum.SurfaceType.Studs or Enum.SurfaceType.Smooth
    p.BackSurface = p.FrontSurface
    p.LeftSurface = p.FrontSurface
    p.RightSurface = p.FrontSurface
    p.Parent = parent
    return p
end
local function at(x,y,z) return CFrame.new(x,y,z) end
local function rgb(r,g,b) return Color3.fromRGB(r,g,b) end
local soil = {rgb(115,72,52), rgb(124,79,57), rgb(120,75,54)}
local turf = {rgb(55,151,31), rgb(61,160,35), rgb(58,156,33)}
local cap = {rgb(78,174,35), rgb(85,182,39), rgb(73,167,32)}
local oak = rgb(154,99,48)
local darkOak = rgb(112,70,34)
local lightOak = rgb(194,143,78)

local ground = group("Ground", hub)
block(ground,"EarthBase",at(0,-7,0),Vector3.new(176,12,160),soil[1],false)
for x = -84,84,8 do
    for z = -76,76,8 do
        local index = ((math.floor((x+84)/8) + math.floor((z+76)/8)*2) % 3)+1
        block(ground,"GrassTile",at(x,-0.5,z),Vector3.new(8,1,8),turf[index],true)
    end
    task.wait()
end

local walls = group("EarthWalls", hub)
local function wallColumn(x,z,axis,inward)
    for row=0,3 do
        local c = soil[((math.floor((x+z+200)/8)+row)%3)+1]
        block(walls,"EarthBlock",at(x,4+row*8,z),Vector3.new(7.94,7.94,7.94),c,true)
    end
    local index = (math.floor((x+z+200)/8)%3)+1
    block(walls,"GrassCap",at(x,34,z),Vector3.new(8,4,8),cap[index],true)
    -- Uneven grass overhangs form square drips down the inner cliff face.
    local drop = index == 1 and 4 or (index == 2 and 8 or 2)
    local offset = axis == "X" and Vector3.new(inward*4,0,0) or Vector3.new(0,0,inward*4)
    local size = axis == "X" and Vector3.new(1,drop,7.9) or Vector3.new(7.9,drop,1)
    block(walls,"GrassOverhang",at(x+offset.X,32-drop/2,z+offset.Z),size,cap[index],true)
end
for x=-84,84,8 do
    wallColumn(x,-76,"Z",1)
    wallColumn(x,76,"Z",-1)
    task.wait()
end
for z=-68,68,8 do
    wallColumn(-84,z,"X",1)
    wallColumn(84,z,"X",-1)
    task.wait()
end

local plots = group("Plots", hub)
local function makePlot(id, origin)
    local plot = Instance.new("Model")
    plot.Name = "Plot"..id
    plot.Parent = plots
    local function piece(name, x,y,z, size, color, studs, material)
        return block(plot,name,origin*at(x,y,z),size,color,studs,material)
    end
    piece("PlotFloor",0,0.22,0,Vector3.new(38,0.44,36),rgb(69,140,34),true)
    local wood = Enum.Material.Wood
    for _,x in ipairs({-18,18}) do
        for _,z in ipairs({-17,17}) do
            piece("CornerPost",x,3.5,z,Vector3.new(1.5,7,1.5),oak,false,wood)
            piece("PostCap",x,7.1,z,Vector3.new(1.9,0.55,1.9),lightOak,false,wood)
        end
        piece("SideBeam",x,6.5,0,Vector3.new(1.3,1.3,35),oak,false,wood)
        piece("SideRail",x,1.05,0,Vector3.new(1,0.9,35),darkOak,false,wood)
    end
    piece("BackBeam",0,6.5,-17,Vector3.new(37,1.3,1.3),oak,false,wood)
    piece("BackRail",0,1.05,-17,Vector3.new(37,0.9,1),darkOak,false,wood)
    for _,x in ipairs({-5.8,5.8}) do
        piece("EntrancePost",x,3.6,17,Vector3.new(1.25,7.2,1.25),oak,false,wood)
    end
    piece("EntranceBeam",0,6.8,17,Vector3.new(13.5,1.3,1.5),darkOak,false,wood)
    local board = piece("OwnerSign",0,8.1,17.8,Vector3.new(12,3.1,1),lightOak,false,wood)
    local gui = Instance.new("SurfaceGui")
    gui.Name = "Face"
    gui.Face = Enum.NormalId.Back
    gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    gui.PixelsPerStud = 50
    gui.Parent = board
    local function lettering(name, textColor, offset)
        local label = Instance.new("TextLabel")
        label.Name = name
        label.BackgroundTransparency = 1
        label.Position = UDim2.fromOffset(offset, offset)
        label.Size = UDim2.new(1,-2*offset,1,-2*offset)
        label.Font = Enum.Font.GothamBold
        label.Text = "LEDIG"
        label.TextColor3 = textColor
        label.TextScaled = true
        label.Parent = gui
    end
    lettering("Highlight",rgb(221,167,98),3)
    lettering("OwnerText",rgb(91,52,24),0)
end
makePlot("01",at(-24,0,-34))
makePlot("02",at(24,0,-34))
makePlot("03",at(48,0,35)*CFrame.Angles(0,math.rad(-140),0))

-- Invisible spawn for testing, positioned in the open courtyard.
local spawn = Instance.new("SpawnLocation")
spawn.Name = "HubSpawnLocation"
spawn.Anchored = true
spawn.Size = Vector3.new(8,1,8)
spawn.Position = Vector3.new(-12,0.5,30)
spawn.Transparency = 1
spawn.CanCollide = false
spawn.Neutral = true
spawn.Parent = ws
return "StudHub generated"
