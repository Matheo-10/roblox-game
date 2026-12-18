# Color Stud Hub

Hub med stud-bakke, høy jordvegg med grønt topplag og tre plots med treverk. To plots står ved siden av hverandre, mens det tredje er vinklet i hjørnet.

## Test

Åpne `Hub.rbxl` i Roblox Studio og trykk Play, eller åpne [Roblox-opplevelsen](https://www.roblox.com/games/70909337702813/Color-Stud-Hub).

## Filer

- `Hub.rbxl` inneholder den ferdige huben.
- `src/GenerateHub.lua` genererer huben i Studio sin Command Bar i redigeringsmodus og erstatter den eksisterende huben.
- `src/PlotService.server.lua` tildeler plots og oppdaterer navneskiltene. Skriptet ligger også i plassfilen.

Det er tre tilgjengelige plots per server. Når en spiller forlater serveren, blir plottet ledig igjen.
