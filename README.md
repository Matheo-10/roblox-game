# Roblox Hub

En fargerik hub med stud-overflater, åtte spillerplots og en sentral møteplass.

## Åpne i Studio

Åpne `Hub.rbxlx` fra Roblox Studio med File → Open from File. Trykk Play for å teste. Spillere får et ledig plot og navneskiltet oppdateres automatisk. Plots frigjøres når spilleren forlater serveren. Spillerne starter ved møteplassen.

## Filer

- `Hub.rbxlx` er den ferdige, selvstendige Roblox-plassen.
- `src/PlotService.server.lua` styrer tildeling av plots.
- `scripts/build.py` bygger plassfilen på nytt fra geometri og skriptet. Kjør `python scripts/build.py` fra prosjektroten etter endringer.

Plassene har foreløpig ingen byggefunksjon eller lagring mellom servere. Sett maks antall spillere til 8 i opplevelsens innstillinger når du publiserer.
