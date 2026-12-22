---
name: anime-vfx
description: "Build anime skill effects in Roblox and VFX Studio, including body auras, explosions, hit sparks, heavy ground cuts and particle cleanup."
---

# Compose from the contact outward

Choose one recognizable shape per weapon. Reserve distinctive petals, moths, runes, bells or firework shells for their owner. Shared helpers can handle haze, edge light, dust and small sparks. Default to particle emitters, textured paths and lighting. Use a hero model only when the scene needs a solid silhouette or parallax that these cannot give.

## Write a layer sheet

| Event | Anchor and motion | Clearance test |
|---|---|---|
| Charge | Low-value glow attached to weapon or driven limb. Vary size over lifetime. | Can the opponent still read the windup? |
| Travel | Core travels on the posed edge. Shed secondary sparks in world space. | Stop the player. Old sparks continue away from the hand. |
| Confirmed hit | One bright accent on the resolved contact plus a short directional spray. | A miss omits contact. Guard and parry use distinct intensity and timing. |
| Afterbeat | Smoke drifts and fragments fall after the flash clears. | The next telegraph remains visible. |

For a body aura distribute attachment points across moving limbs and chest. Mix a locked soft layer with released particles. Avoid one persistent bright dot halfway down the blade. For a pillar, establish a foot on the floor, accelerate the narrow rising core, expand the crown, then leave drifting haze below the falling debris. Stagger layer onset and peak instead of multiplying all rates by three.

## Match the footprint

Use the server-resolved lane start, direction, length or disc center for a field. Raycast onto the real surface and project attack direction onto the tangent plane. Skip unsupported floor effects over a void. If a Beam curves, place leaf accents along the same cubic curve. For control points P0 through P3 use (1−t)³P0 + 3(1−t)²tP1 + 3(1−t)t²P2 + t³P3. Straight interpolation floats off the middle.

For a heavy blade plant open a short tapered seam along travel, lift paired fragments directly from both lips, and match the sampled material and color. Give them outward momentum, gravity and a short settle. Keep them cosmetic. A grazed floor gets a smaller scrape. Air swings get no crater. Use a circular wave only for a radial force.

## Work in the available editor

When the VFX Studio bridge exists, read its live help in the intended Edit session. Inspect the emitter template, texture alpha, grid and timing before cloning. Preserve compatible flipbook settings. For a flipbook, check cell order and transparent padding by stepping the texture in isolation. For a slash particle used as an accent, align its plane with the slash, rotate the sprite to match travel, and set initial speed to zero if it should stay on that plane. Preview the actual sprite on a dark and a pale floor. Disable continuous emission for one-shot bursts. Keep the parent alive through the longest delayed tail, then clear events and objects even on cancellation.

Reduce remote detail by distance and quality. Measure overlapping effects, transparent area and lingering instances after repeated casts. Preserve the active area and parry cue first.
