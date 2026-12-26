---
name: sim-map
description: Build the world of a Roblox simulator - the long lane, locations or biomes with their own ground, props, sky and things that fly, the plaza with shops and leaderboards, player plots that are built brick by brick, invisible walls, light, water, loading, and a scripted check for flickering (z-fighting) faces. Use it whenever the user mentions map, world, location, biome, island, plaza, lobby, spawn, plot, base, leaderboard boards, spacing, sky, lighting, waterfall, props, "too empty", "too close together", "in the way", flickering or overlapping textures, falling into the void, or things that load late.
---

# Map

Game folder: your project. The file names below are the ones from Throw a Sword, the game these skills were made from. Use them as a layout, or map them to your own files.

| File | Job |
|---|---|
| `src/shared/Layout.luau` | Where everything stands. The only place for positions |
| `src/server/StudioTools/BuildMap.luau` | Builds the whole map in Edit from the installed models |
| `src/server/StudioTools/SetMood.luau` | Sky and light in Edit |
| `tools/moods.py` | Writes `src/shared/Moods.luau`: sky, light, air and particles per location |
| `tools/skies.py` | Makes the sky pictures from your own panoramas |
| `art/blender/world.py`, `world2.py`, `sky.py` | Rocks, trees, ground pieces, things in the sky |
| `art/blender/plots.py`, `plots2.py` | Plots |
| `src/client/World.luau`, `Water.luau`, `Plots.luau` | What the client shows, moves and hides |

The map is built by a script, never moved by hand. A hand-moved part is gone after the next build. To move something, change `Layout.luau` or `BuildMap.luau` and build again:

```lua
require(game.ServerScriptService.Server.StudioTools.BuildMap:Clone())()
require(game.ServerScriptService.Server.StudioTools.SetMood:Clone())("Meadow")
```

Run both in Edit, then save the place. `StreamingEnabled` has to be off, because the camera flies far ahead of the character.

## The plan

- The hub is at the start, the lane goes away from it in one straight line. Each location is `Length` 384 studs with five objects, the first at -92, then one every 62.
- Eight plots in four rows, two at a time, facing the middle path. `PlotScale` 1.2, rows at 138, 210, 282 and 354.
- Shops and leaderboards are between plots and lane. They are large and have clear space around them. Both of these failed in the first version: small boards, and plots right beside boards.
- The path stays free. Test it: walk from the plot to the lane without turning.
- Players appear in front of their own plot.

## A new location

1. Theme: ground, rock and leaf colours in `world2.py` (`NEW`), a floor and props in `BuildMap.luau` (`FLOOR`, `PROPS`). A prop has a weight, a scale and whether it stands near, middle or far.
2. Light: one line in `tools/moods.py`, then run it. Each location gets its own hour of the day and air colour.
3. Sky: a panorama you may use, recoloured by `skies.py`. Roblox names the left and right side the other way round (see the note in the file).
4. In the air: its own things in `SKY` in `BuildMap.luau`. No two locations share them. Nothing there may look like something players can cut.
5. Objects, animals and swords: `sim-models`, `sim-pets`. Opening day: `sim-liveops`.

Every location has to be recognised from one screenshot. Each biome has its own things, not only its own colours.

## Rules for building

- Nothing floats, except things that fly for a reason. Props stand on ledges (`Ledges.luau`, written by `ledges.py`).
- Random positions use a seeded `Random`, so the map is the same after every build.
- What stops players is one invisible box, not the mesh. A box in front of a SurfaceGui takes its clicks, even with `CanQuery` off: keep it behind the face.
- Collision for players is also a wall for the camera (see `sim-camera`).
- Props that are only decoration get the tag `Extra`, things in the sky `Floaty`. The setting for low map detail hides them.
- There is a floor under everything, or a way back up. Falling forever happened once.

## Flickering faces

Two faces in the same plane flicker. Prevent it: never let two pieces share a plane. `BuildMap.luau` moves one side by 0.4 studs where rock crosses rock. Check it after every build:

Run `scripts/zfight.luau` with `execute_luau` in Edit. It reads only, and reports the pairs with place and names. Two parts that look exactly the same are left out. It knows block parts only, so look at meshes by eye: fly the camera low over the ground and watch the edges.

## Loading

- The far locations wait in `ReplicatedStorage.Places` and are moved into the world once. After that they are only hidden (`World.hide`, `LocalTransparencyModifier`). Taking them out would load every mesh again.
- `PreloadAsync` alone is not enough for a mesh that is not in the world. The next level of a plot therefore waits 150 studs under the ground.
- `World.detail` holds what "low" means: no shadows, fewer locations ahead, no decoration.

## Plots

A bought plot is built brick by brick from `Bricks.luau`. Only one such film runs at a time, because two pull the camera to and fro. `Layout.onPlot` says whether something is on it.
