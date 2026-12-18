"""Build the standalone Roblox XML place using only the Python standard library."""
from pathlib import Path
import xml.etree.ElementTree as ET
import math
from itertools import count

ROOT = Path(__file__).resolve().parents[1]
place = ET.Element("roblox", {"version": "4"})
ET.SubElement(place, "External").text = "null"
ET.SubElement(place, "External").text = "nil"
referents = count()

def item(parent, cls, name):
    node = ET.SubElement(parent, "Item", {"class": cls, "referent": f"RBX{next(referents)}"})
    props = ET.SubElement(node, "Properties")
    prop(props, "string", "Name", name)
    return node, props

def prop(props, kind, name, value):
    ET.SubElement(props, kind, {"name": name}).text = str(value)

def vec(props, kind, name, values, keys):
    el = ET.SubElement(props, kind, {"name": name})
    for k, v in zip(keys, values):
        ET.SubElement(el, k).text = str(v)

def rgb(h):
    return tuple(int(h[i:i+2], 16)/255 for i in (0, 2, 4))

def color(props, name, h):
    vec(props, "Color3", name, rgb(h), "RGB")

def part(parent, name, pos, size, hue, stud=False, cls="Part", rotation=None):
    node, p = item(parent, cls, name)
    prop(p, "bool", "Anchored", "true")
    prop(p, "token", "Material", 256)
    prop(p, "token", "TopSurface", 3 if stud else 0)
    prop(p, "token", "BottomSurface", 0)
    vec(p, "Vector3", "size", size, "XYZ")
    cf = ET.SubElement(p, "CoordinateFrame", {"name": "CFrame"})
    vals = (*pos, *(rotation or (1,0,0,0,1,0,0,0,1)))
    for k, v in zip(("X","Y","Z","R00","R01","R02","R10","R11","R12","R20","R21","R22"), vals):
        ET.SubElement(cf, k).text = str(v)
    color(p, "Color", hue)
    return node, p

def sign(parent, name, x, y, z, title, hue, side=0):
    rotation = (-1,0,0, 0,1,0, 0,0,-1) if side == 2 else ((0,0,side, 0,1,0, -side,0,0) if side else (1,0,0, 0,1,0, 0,0,1))
    node, _ = part(parent, name, (x,y,z), (10,3.5,0.7), "243154", rotation=rotation)
    gui, gp = item(node, "SurfaceGui", "Face")
    prop(gp, "token", "Face", 5)
    prop(gp, "token", "SizingMode", 1)
    prop(gp, "float", "PixelsPerStud", 45)
    label, lp = item(gui, "TextLabel", "Label")
    prop(lp, "string", "Text", title)
    prop(lp, "bool", "TextScaled", "true")
    prop(lp, "bool", "TextWrapped", "true")
    prop(lp, "token", "Font", 19)
    color(lp, "TextColor3", "FFFFFF")
    color(lp, "BackgroundColor3", hue)
    prop(lp, "float", "BackgroundTransparency", 0)
    size = ET.SubElement(lp, "UDim2", {"name":"Size"})
    for k,v in zip(("XS","XO","YS","YO"), (1,0,1,0)):
        ET.SubElement(size,k).text = str(v)
    return node

ws, _ = item(place, "Workspace", "Workspace")
hub, _ = item(ws, "Model", "Hub")
terrain, _ = item(hub, "Folder", "Island")
part(terrain,"Foundation",(0,-5.5,0),(140,8,250),"3955A5")
part(terrain,"EdgeStripe",(0,-2.1,0),(142,1,252),"FFCB48")
part(terrain,"Deck",(0,-0.8,0),(140,1.6,250),"59C9B5",True)
roads, _ = item(hub,"Folder","Walkways")
part(roads,"MainWalk",(0,0.06,0),(28,0.12,244),"58A5EF",True)
for x in (-17,17):
    part(roads,"LaneStripe",(x,0.08,0),(1,0.16,242),"FFDD61")
for z in range(-116,117,8):
    for x in (-11,11):
        part(roads,"LaneMarker",(x,0.16,z),(1,0.12,2),"B6E5FF")
part(roads,"CentralPlaza",(0,0.19,0),(26,0.22,26),"FFB94D",True)
spawn, sp = part(ws,"HubSpawn",(0,0.4,0),(8,0.3,8),"FFE381",False,"SpawnLocation")
prop(sp,"bool","Neutral","true")
prop(sp,"float","Transparency",1)
prop(sp,"bool","CanCollide","false")
gates, _ = item(hub,"Folder","Gateway")
for z in (-114,114):
    for x in (-15,15):
        part(gates,"Foot",(x,0.7,z),(5,1.4,5),"FFCF4D",True)
        part(gates,"Column",(x,7,z),(3,13,3),"F46792",True)
        part(gates,"Cap",(x,13.5,z),(4,1.5,4),"FFCF4D")
    part(gates,"Beam",(0,14,z),(34,3,3),"5164D9",True)
    # The north gateway faces the plaza.
    if z < 0:
        sign(gates,"HubTitle",0,14,z+1.9,"HUB","5B61D9",2)
    else:
        sign(gates,"HubTitle",0,14,z-1.9,"HUB","5B61D9")
plots, _ = item(hub,"Folder","Plots")
palette = ["F45D87","FC9251","A57AF1","36BDE2","FFCC48","64C969","687DF4","EF6AB5"]
for i, hue in enumerate(palette):
    side = -1 if i < 4 else 1
    z = (-84,-28,28,84)[i % 4]
    x = side * 43
    plot, _ = item(plots,"Model",f"Plot{i+1:02}")
    part(plot,"Base",(x,0.25,z),(46,0.5,46),"263D70")
    part(plot,"BuildFloor",(x,0.62,z),(42,0.24,42),hue,True)
    for dz in (-22,22):
        part(plot,"Border",(x,0.76,z+dz),(46,0.5,1),hue)
    part(plot,"OuterBorder",(x+side*22,0.76,z),(1,0.5,44),hue)
    # Leave an opening on the side facing the main walkway.
    for dz in (-15,15):
        part(plot,"EntranceBorder",(x-side*22,0.76,z+dz),(1,0.5,14),hue)
    for dx in (-20,20):
        for dz in (-20,20):
            part(plot,"CornerPost",(x+dx,1.2,z+dz),(1.8,1.8,1.8),"FFE087")
    # Signs face the central walkway.
    sx = x - side*16
    part(plot,"SignPost",(sx,2.1,z-13),(0.9,3,0.9),"263D70")
    sign(plot,"OwnerSign",sx,4.1,z-13,f"PLOT {i+1:02}",hue,side)
    part(plot,"Access",(side*19,0.18,z),(4,0.22,8),"FFDD61")

lighting, lp = item(place,"Lighting","Lighting")
color(lp,"Ambient","8B9CC0")
color(lp,"OutdoorAmbient","B6C7EA")
prop(lp,"float","Brightness",2)
prop(lp,"string","TimeOfDay","14:00:00")
server, _ = item(place,"ServerScriptService","ServerScriptService")
script, sc = item(server,"Script","PlotService")
prop(sc,"ProtectedString","Source",(ROOT/"src"/"PlotService.server.lua").read_text(encoding="utf-8"))
ET.indent(place)
ET.ElementTree(place).write(ROOT/"Hub.rbxlx", encoding="utf-8", xml_declaration=True)
