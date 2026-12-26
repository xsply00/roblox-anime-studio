---
name: sim-juice
description: Make actions in a Roblox simulator feel good - bursts, flying cubes, confetti, comic words, damage and money numbers, screen flash, speed lines, trails, outlines, slow motion, sound effects, music, and the big reveal of a rare find with silhouette and counting odds. Use it whenever the user says juicy, satisfying, boring, flat, more effects, VFX, particles, outline, "like an anime", boom, sound, SFX, music, volume, "sounds like a reward", reveal, animation of a rare drop, or complains that effects are too large, too many, or that outlines disappear.
---

# Feel: effects, sound, reveal

Game folder: your project. The file names below are the ones from Throw a Sword, the game these skills were made from. Use them as a layout, or map them to your own files.

| File | Job |
|---|---|
| `src/client/Fx.luau` | All effects |
| `src/client/Sfx.luau`, `src/shared/Sounds.luau` | Playing sounds; the list of sounds by role |
| `src/client/UI/Banner.luau` | The reveal: name, chance, stars |
| `src/client/Flight.luau` | `reveal`: the film around it |

## One rule: size follows meaning

What happens every second is small and short. What happens once an hour fills the screen. In Throw a Sword the training words and the power numbers had to become smaller, and a homerun sound was replaced, because all of them felt like a reward each time. Decide the level before you build the effect:

| Level | Example | Allowed |
|---|---|---|
| Every second | A hit on the dummy | Small number, one burst, soft sound with changing pitch, a little shake |
| Every throw | A cut | Flash 0.18, cubes in the colours of the object, a pitch that climbs with each cut |
| The end of a throw | The last cut | Slow motion, 0.4 flash, 26 cubes |
| A new find | A rare animal | Silhouette, counting, rays, confetti, fanfare |

## Effects

`Fx.burst(kind, position, options)`, `Fx.chips` (flying cubes, give it the real colours of the object from `ChipColors`), `Fx.confetti`, `Fx.number`, `Fx.word`, `Fx.flash`, `Fx.lines`, `Fx.bars`, `Fx.trail`. Every effect ends by itself, and at most 110 flying cubes live at once.

Several small things at the same moment feel stronger than one large thing: burst, cubes, sound, shake and a kick of the field of view, all in the same frame as the contact. An effect that comes 0.1 seconds late feels weak.

New effects check the settings: `Fx.Low` (fewer particles), `Cam.Calm` (less shake), and the switch for flashes.

## Outlines

`Fx.outline` puts a `Highlight` with `Occluded` on swords, objects and animals. Roblox draws at most 255 per client. The outlines have to be visible at every distance where the thing is visible: do not switch them off by distance, and AUTO quality must not switch them off either. Only the player does that (`Fx.Lines`). During the reveal `Fx.only` keeps one and turns off the rest, which would shine through the rays.

## Sound

- Code names a role, never an id: `Sfx.play("Slice", pitch, volume)`. The roles are in `Sounds.luau` with id, volume and `From`, which skips silence at the start of a file. A sound with 0.1 seconds of silence feels late.
- Finding sounds: write the roles into `art/sfx/spec.json` and use the skill `roblox-sfx`. It searches the Creator Store and measures in Studio. You cannot hear them, so say so and let the user judge.
- Change the pitch a little each time (`0.9 + math.random() * 0.2`). For a series let it climb.
- Fanfares only for rewards that are real and rare.
- Music is one song at low volume, always the same. It gets quieter in the reveal (`Sfx.duck`). Never let it depend on the location: that was taken for a random change after every update.
- Music and sound have separate sliders in the settings.

## The reveal

1. The server has decided long ago. The client creates the animal when the throw starts, 200 studs below, so it is loaded.
2. Something rare (`Banner.rare`) appears as a black shape (`Animals.hide`).
3. The chance counts up, "1 IN 90,000", faster and faster, with a rising sound (`Banner.tease`, `Banner.count`). The rarer, the longer: 1.2 to 3 seconds.
4. In the last quarter of a second the number stands still. Then everything in one frame: flash, colour, confetti, fanfare, name, dance.
5. A tap ends the wait at any time.

A common animal gets the short version. If everything is a big moment, nothing is.

The luck counter during the flight runs up in tenths (0.5, 23.4), not in whole steps, and shakes at each doubling.

## Check it

Record the moment with `video_capture`, make a sheet of pictures, and look at the frame of the contact. Do it once more at the lowest effects setting. Then play it ten times in a row: whatever annoys by then is one level too large.
