---
name: sim-camera
description: Scripted cameras for a Roblox simulator - following a thrown or flying thing like a drone, zooming slowly over a whole flight, wind-up cutscenes with black bars, the reveal shot, fixed views for training, building films, shake and field-of-view kicks, and stopping the camera at walls and floors. Use it whenever the user talks about the camera, zoom, cutscene, cinematic, FPV, angle, "the camera glitches", "goes through the wall", jumps, shakes too much, motion sickness, or when a view is stuck after a scene.
---

# Camera

Game folder: your project. The file names below are the ones from Throw a Sword, the game these skills were made from. Use them as a layout, or map them to your own files. Everything goes through `src/client/Cam.luau`. Nothing else may write to `CurrentCamera`, because two writers in one frame are a glitch.

| Call | Use |
|---|---|
| `Cam.set(cf, fov)` | One frame of a scripted shot. Call it every frame |
| `Cam.release(seconds)` | Give the camera back to the player, with a blend |
| `Cam.view(fn, seconds)` | A fixed view for a place (training, throw line). `nil` ends it |
| `Cam.behind()` | Turn behind the character, after it appears or leaves a place |
| `Cam.shake(power)`, `Cam.kick(fov)` | Impact. Both respect the calm setting |
| `Cam.Lift` | Raises the player's camera over a large animal on the head |
| `Cam.Through` | Things that are solid for players, but not for the camera |
| `Cam.Calm` | The setting: less shake, less zoom, one angle |

## Following a flight

Look at `Flight.play` in `src/client/Flight.luau`. What makes it feel good:

- The camera has a goal and moves towards it: `off:Lerp(goal, 1 - math.exp(-dt * ease))`. This is the same at 30 and at 144 frames a second. A fixed share per frame is not.
- It starts far away and comes closer over the whole flight, never in steps: `far = FAR * (NEAR / FAR) ^ done`, where `done` runs from 0 to 1. `FAR, NEAR` are 2.8 and 0.75. A power curve looks even, a straight line does not.
- Speed grows to a cruise and has a limit of 760 studs a second. Faster than that, and nobody sees what is cut.
- Each location has its own angle in `CHASE`: beside, below, above, tilted. The change is a blend, not a cut.
- The thing flies through everything on its way. Skipping locations with a teleport was noticed at once.
- The last cut is slow, all others are fast. That contrast is the reward.
- The sword gets larger for large objects, so it stays visible.

## A short scene before the action

`Flight.windup` takes 0.55 seconds, 0.85 for the lucky throw: black bars, a low angle in front of the character, then the throw. Keep it below one second, because it plays before every throw. A tap makes it 2.4 times as fast.

## The reveal

The camera waits where the animal lands, with the cut thing behind it. Distance is `12 + height * 1.5`, so a small and a giant one both fill the picture. It swings slowly by a few degrees. What stands in the way is hidden with `World.hide`.

## Fixed views

While training, the player's own camera jumped 22 times in 30 seconds, because the flying cubes counted as walls. A fixed view solved it. Use `Cam.view` whenever the character stands still for a task.

## Walls and floors

Roblox stops its camera only at visible parts. The walls of these maps are invisible boxes, so `pull` in `Cam.luau` checks the line from the head to the camera with a ball and with a ray. It comes closer at once and goes back slowly. When it is right behind the character, the body fades out.

- `CanQuery = false` does nothing on a part that collides. Put such a part into `Cam.Through`.
- Everything that flies around (`Workspace.Effects`) has to be in `Cam.Through`.
- Trees have no box, so the camera can still go into them.

## Traps

- Set `Camera.Focus` too. At low graphics Roblox draws only what is near the focus, and long flights went through an empty world. `Cam.luau` does it.
- Only one film at a time. Block the second one or let it wait.
- Always end a scene, also when the character dies or leaves in the middle. `Flight.cancel` shows how.
- A long `execute_luau` in the client during a scene leaves the camera stuck. That is the test tool, not the game (see `sim-testing`).

## Check it

1. Run `scripts/camera_jumps.luau` from the skill `sim-testing`, do the scene, run it again. For a fixed view and for walking it has to report 0 jumps. A fast flight moves more than 2 studs per frame, so raise `JUMP` there.
2. Record a video and make a sheet of pictures from it. A jump is visible as one picture that does not fit.
3. Test with the calm setting, on a small phone picture, and with the largest animal.
