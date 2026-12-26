---
name: sim-training
description: The training or clicking part of a Roblox simulator - a dummy station on the player's plot, funny cartoon attack animations, a dummy that reacts, auto training, tap speed, combos, speed-boost bubbles, holding the character in place and letting it go. Use it whenever the user mentions training, dummy, punching bag, clicking, auto clicker, AFK, combos, attack animations, "training is boring", power gain per hit, boosts while training, or a character that gets stuck in or slips out of a station.
---

# Training

Game folder: your project. The file names below are the ones from Throw a Sword, the game these skills were made from. Use them as a layout, or map them to your own files.

Players spend more time here than anywhere else, so it has to be fun to watch without touching anything.

| File | Job |
|---|---|
| `src/client/Main.client.luau` | `hit`, `placeAt`, `hold`, `release`, `leave`, `catch` |
| `src/client/Moves.luau` | The nine moves with word, colour, sound and shake |
| `src/client/Plots.luau` | `GAGS`: what the dummy does; `Plots.hitDummy` |
| `src/client/UI/Bubbles.luau` | The bubble that gives double speed |
| `tools/train_anims.luau` | Writes the animations |
| `src/server/Main.server.luau` | Counts the hits |

## The station

- A ring on the own plot. Whoever steps well inside it (70 % of the radius) is put on one spot, looks at the dummy, and training starts by itself.
- The camera has a fixed view while training (`Cam.view`), see `sim-camera`.
- Leaving works in three ways: the STOP button, B on a gamepad, or walking away for a moment. The moment is `LEAVE`: 0.8 for training, 0.25 at the throw line. With a short moment in training people slip out by accident.
- After leaving, the character stands outside of the ring and looks away from the dummy.
- Nobody is caught while carrying an animal, or while just walking by.
- `hold` sets the speed to 0 first and anchors half a second later. An anchored character keeps the running animation it had.
- Training goes on behind an open menu.

## Moves

Each of the nine moves has an uploaded R15 animation, the moments of contact in seconds, a comic word, a colour and a sound. They come in random order from a bag, so none repeats at once. Every tenth is the home run: the dummy flies away and comes back, and what was earned meanwhile is shown when it lands.

Style: cartoon slapstick, not combat. A poke with one finger, a hammer on the head, a spinning top, a bump with the back. The dummy plays along (`GAGS`): it spins, gets flat, sees stars, falls over and hops back.

A new move:

1. Write it in `tools/train_anims.luau` as key poses. Letters stand for limbs, `CROUCH`, `BEND` and `STAR` are ready poses. Anticipation, one fast contact, a long funny end.
2. `lune run tools/train_anims.luau` writes `Uploads/train_<Name>.rbxm`.
3. Ask the user, then upload it with `open_cloud_invoke` as `assetType` "Animation".
4. Add it to `MOVES` with the contact times, and a gag with the same name to `GAGS`.
5. Record a video and check that word, sound and dummy react in the same frame as the contact.

Other players see the moves too: animations travel by themselves, and each client adds effects when it sees one start.

## Numbers

- At most `HitsPerSecond` 2.6. The server counts with a bucket and ignores the rest. Without tapping it hits every 0.75 seconds, tapping is faster, the pass for auto training gives the full speed.
- Popups are small and in the same blue as the power display.
- The dummy level decides the gain. The gain never depends on the animation.

## Bubbles

Every 10 to 20 seconds a bubble comes up on the screen (112 units large, stays for 6 seconds, the first one after 3). Popping it gives double speed for 2 seconds. The server allows one per 9 seconds and only then accepts twice as many hits. Numbers: `Economy.BubbleEvery`, `BubbleTime`, `BubbleSpeed`.

This is the pattern for every small reward for being awake: it is optional, it is short, it never punishes those who are away, and the server knows the limit.

## Check it

Train for two minutes without touching anything: is it still nice to look at? Then tap as fast as possible: the power in the attributes grows no faster than the limit. Then open a menu, carry an animal, walk across the ring, die in the ring.
