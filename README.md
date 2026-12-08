# Pet System

Egg hatching and pets for Roblox: buy an egg, watch it hatch, and keep the pet.

<!-- TODO: add a GIF or video here -->

## Features

- Egg purchases handled on the server by `EggService`; the client only sends the request.
- Weighted random odds per egg, shown in an odds panel.
- Hatch cinematic with camera and visual effects.
- Pet inventory UI and pet models handled on the client.
- Eggs and pets defined in config files (`EggConfig`, `PetConfig`).
- Currencies and pets saved with ProfileStore.

## Structure

```
src/
  server/Services/   EggService, PetService, EconomyService, DataService
  client/            EggController, HatchCinematicController, EggOddsUIController
  shared/Config/     EggConfig, PetConfig, visuals
```

## Tech

- Typed Luau
- [Knit](https://github.com/Sleitnick/Knit) services and controllers
- [ProfileStore](https://github.com/MadStudioRoblox/ProfileStore) for player data
- [Rojo](https://rojo.space) and [Wally](https://wally.run) for the project and packages

## Running it

You need [Rokit](https://github.com/rojo-rbx/rokit) to install the toolchain (Rojo and Wally).

```bash
rokit install
wally install
rojo build -o PetSystem.rbxl
rojo serve
```

Open `PetSystem.rbxl` in Roblox Studio and connect the Rojo plugin.
