---
name: sim-models
description: Make detailed voxel models for a Roblox simulator in Blender from scripts - swords and other tools, giant objects that can be cut open with rooms inside, dummies, plots, decorations - render previews, export, upload and install them in the place. Use it whenever the user wants new or better swords, tools, weapons, objects, props, dummies, "more detailed", "every one should be different", "make it bigger", a cut-open look, or when a model is missing, has the wrong size, looks plain, or has to be uploaded again. For animals and mutations use sim-pets, for the world use sim-map.
---

# Models

Game folder: your project. The file names below are the ones from Throw a Sword, the game these skills were made from. Use them as a layout, or map them to your own files. Everything here happens in `art/blender`. Every model is a Python function that fills a grid of small cubes. No model is made by hand, so any of them can be changed and built again.

| File | Holds |
|---|---|
| `voxkit.py` | The kit: grid, shapes, colours, shading, meshes, camera, export |
| `swords.py`, `swords2.py`, `swords3.py` | 130 swords, marked `@sword` |
| `objects.py` to `objects4.py` | 80 objects that can be cut, marked `@obj` |
| `dummies3.py`, `world.py`, `world2.py` | Dummies and map pieces |
| `plots.py`, `plots2.py` | Plots |
| `look_swords.py`, `look_objects.py`, `look_dummies.py`, `look_plots.py` | Pictures for checking, written to `art/previews` |

## How a model is written

Open the newest file of the kind you need and copy the closest model. Conventions:

- The front looks to -z, the feet stand on y = 0. A sword has its grip below y = 0 and its blade above.
- `Vox` is the grid with two cells per unit. `v.X`, `v.Y`, `v.Z` are arrays, so a shape is a condition: `v.put(condition, colour)` adds, `v.paint` colours only what is there, `v.cut` removes.
- Shapes: `box`, `rbox` (round edges), `ell` (ball), `cyl`, `mcylz` (disc towards the viewer), `line`. `front` draws on the visible front, `mirror` copies one half.
- `lite` and `dark` make the neighbour colours. `strokes`, `shade` and `noise` give the painted look. A surface in one flat colour looks cheap.
- Glowing colours are passed when the model is created. They become their own Neon mesh.
- The limit is 9,900 quads per mesh, about 20,000 triangles, because Roblox refuses more. `voxkit` splits models into several meshes.

## What makes it good

- The silhouette is recognised as a black shape at the size of a thumbnail. Exaggerate the one thing that makes it what it is.
- Three sizes of detail: the big form, parts (guard, handle, windows), and small things (rivets, stitches, highlights).
- Every model has its own idea. The same blade in another colour does not count.
- Later ones are richer than early ones, so the shop shows progress without reading.
- Objects are larger than the character.
- Colours are bright and warm. The shadows are violet or blue, never black.

### An object that is cut open

`CUT` holds the height of the cut. The builder splits the model into a lower part and a lid. The inside is the reward for the eye, so build it: `hollow`, `cave`, `layers` and `room` make walls, a floor, furniture, a lamp and a small joke. Do not mark the cut on the outside: nothing may hint that the thing can be cut.

## Build, look, repeat

Keep one Blender running, so a picture takes seconds:

```
blender -b --factory-startup --python server.py   (in the background)
python job.py look_swords.py 0 10 swords3:S3
```

`job.py` sends a script to that Blender and prints its answer. Open the picture in `art/previews` and compare it with the list above before going on. Up to four of these Blenders work side by side.

## Into the game

1. **Export.** `python job.py build_static.py <file> <module:group:range>`, for example `swords_n swords3:S3:0-10`, writes `Uploads/<file>.glb`. Keep each file under 20 MB.
2. **Upload.** Ask the user first, an upload publishes the file to their account. Then `open_cloud_invoke`, POST `/assets/v1/assets`, `assetType` "Model", scopes `asset:read` and `asset:write`, the creator is the user's id. The answer is an operation: ask `/assets/v1/operations/<id>` until it is done, then take the asset id. About one in ten fails with "Unknown Error": send it again.
3. **Id.** Put it into `STATIC` in `src/server/StudioTools/Install.luau`.
4. **Data.** `python manifest.py` writes `Meshes`, `ChipColors`, `Cuts` and `Bricks` (`clips.py` writes `Clips`). Never edit those by hand. `python manifest.py meshes` is enough when nothing to cut and no plot changed.
5. **Names.** Add the model to `Catalog.luau` in the right place, and a price through `sim-economy`.
6. **Install.** With Rojo connected, in Edit: `require(game.ServerScriptService.Server.StudioTools.Install:Clone())("static")`. It reports what is missing and what has the wrong size. Then save the place.

## Known traps

- `Clone()` in the install line is needed: Studio keeps the first version of a module that was required.
- A mesh is loaded only while its part is in the world. Show a new thing by moving it, not by creating it at that moment (`park` in `Plots.luau`).
- Do not take a model out of the world to hide it. Its meshes load again for seconds. Use `LocalTransparencyModifier`.

