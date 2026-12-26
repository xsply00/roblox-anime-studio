---
name: sim-testing
description: Test a Roblox simulator in Studio through the Roblox Studio MCP - start anywhere in the game with a test save, drive the character, tap buttons, emulate a phone, record video and turn it into a picture sheet, measure frame time, count camera jumps, find text that does not fit. Use it before saying that anything in a Roblox game works, and whenever the user says test it, check it, "does it work", lag, FPS, stutter, bug, glitch, "it looks wrong on my phone", or when an MCP click, screenshot or script in Studio does something strange.
---

# Testing in Studio

Game folder: your project. The file names below are the ones from Throw a Sword, the game these skills were made from. Use them as a layout, or map them to your own files.

## Before anything else

The person may be playing. Ask Studio for its state (`get_studio_state`) first. If a playtest is running that you did not start, do not stop it and do not send clicks or keys. Work in Edit or wait.

Code comes from disk through Rojo. Edit the file, never the script in Studio. After an edit check that it arrived: search the source in Edit for a piece of the new text.

## First the checks without Studio

They take seconds, so run them all at once from the game folder:

```
stylua --check src tests & selene src & lune run tests/economy.spec.luau & lune run tests/event.spec.luau & rojo build default.project.json -o art/check.rbxl & wait
```

## Start anywhere

Set the attribute `TestSave` on Workspace in Edit to a JSON text: power, cash, sword, animals, bag. It works only in Studio, and nothing is saved while it is set. Use it to test the end of the game, a full bag, or an old save without a new field. Remove it before saving the place.

## A playtest

1. `start_stop_play` with start, then `task.wait(12)` in the Server until character and data are there.
2. Do the thing. Move the character by setting the `CFrame` of its root on the client, tap with `user_mouse_input`, press keys with `user_keyboard_input`.
3. Read the result from attributes of the Player and from the console, not only from a picture.
4. Stop, then wait 3 seconds before you run anything in Edit.

Strange things that are the tool and not the game:

- A click by path hits the wrong button when several have the same name. Rename the one you want in the client first.
- A long `execute_luau` in the client leaves a scripted camera stuck, because the tool puts back the camera type it found. Start watchers with `task.spawn` and return at once, then ask for the result in a second call.
- `require` of a client module from `execute_luau` gives a second copy with its own state. Look at the interface and the world instead.
- Sounds cannot be heard, only measured (`PlaybackLoudness`).
- The join window of a group never answers in Studio. Messages like "StudioAccessToApisNotAllowed" are normal while API access is off.
- Studio may run at 10 to 60 frames a second. Timing that looks wrong there has to be measured with `os.clock()`.

## Ready scripts

Paste them into `execute_luau`. Both only read.

| Script | Datamodel | Finds |
|---|---|---|
| `scripts/ui_fit.luau` | Client | Text that does not fit, buttons that are cut off or too small |
| `scripts/camera_jumps.luau` | Client | Jumps of the camera. Run it to start, do the scene, run it again for the result |
| `zfight.luau` in the skill `sim-map` | Edit | Flickering faces |
| `scan_scripts.luau` in the skill `sim-release` | Edit | Foreign code |

## Phone

In Edit: `game:GetService("StudioDeviceSimulatorService"):SetDeviceAsync("iphone_6_Plus")`, wait 2 seconds, test, then `StopSimulationAsync()`. This shows size and layout. It does not show speed or real touch, so a real phone is still needed before launch.

## Movement and timing

A still picture does not show timing. `video_capture` start, do it, stop. The answer names the file. Then:

```
ffmpeg -v error -y -i "<file>" -vf "fps=5,scale=400:-1,tile=5x8" -frames:v 1 sheet.png
```

Raise `fps` to 15 and cut a short piece with `-ss` and `-t` to see one contact. Look at the sheet before you say that it works.

## Speed

Measure before and after, at the same place, with the same camera: average `Stats.RenderGPUFrameTime` and `Stats.RenderCPUFrameTime` over 60 frames, and `Stats.SceneTriangleCount`. Do each twice. To find what is expensive, hide one group (`LocalTransparencyModifier = 1`) and measure again. Usual causes: shadows, triangles far away, many ViewportFrames, one loop per animal instead of one for all.

## Finish

- Stop the playtest you started, remove `TestSave`, switch the simulator off, and unbind what you bound.
- Report what you saw and what you did not test. "Not tested on a real phone" is a useful sentence. "Should work" is not.
