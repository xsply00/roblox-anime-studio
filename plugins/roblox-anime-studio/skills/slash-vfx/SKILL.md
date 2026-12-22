---
name: slash-vfx
description: "Fix inward streaks, jagged corners, empty slash bands, incorrect trail lifetimes and black texture rectangles in Roblox attacks."
---

# Read the slash in blade space

Capture one swing at full width from behind and above. Choose a second swing that reverses direction, then repeat after turning the player 90 degrees. Record the active renderer, asset, attachment order, length mode and lifetime for each sword. Compare a working weapon against the failing weapon before changing shared code.

## Make the surface continuous

1. After the rig pose has settled for a frame, sample the actual grip transform. Transform heel and tip from the same blade-local frame. Preserve each pair with its time and attack identity. Derive forward travel from successive samples. Cross-section runs from heel to tip. World compass direction is irrelevant.
2. Start a new strip at an equip, teleport, long sample gap, abrupt reversal or new attack. Inspect the raw tip path before smoothing it. A fast spin crammed between two keys creates a chord through the player. Redistribute pose keys, preserve unwrapped roll, then subdivide high-curvature spans. Keep paired points ordered.
3. Resample by accumulated travel. In a UV-controlled strip use U = distance / tile length + phase and V across the width. Where transparent masks and native Trails suffice, use one continuous textured Trail following the blade cross-section. Short Beams can supply the soft body. Restarting a directional texture at every Beam produced radial teeth in a real test.
4. Debug with one asymmetric streak and one bright end. If the streak runs toward the hand, check axis mapping and segment resets. If it runs lengthwise but backwards, flip progression or scroll sign. Rotating the image only helps a genuinely transposed image. Test the live fallback before replacing uploaded art.
5. Give the main stroke a soft colored body, an irregular high-value spine and a restrained frayed edge. Offset the highlights along the path. Taper both ends with width and transparency. Freeze the last good curve in space as the arm recovers. Keep visual duration separate from damage.

## Diagnose by subtraction

| Symptom | Isolate first |
|---|---|
| A black rectangle rotates with the camera | Preview the alpha on two backgrounds. Check that the asset is a mask and its flipbook layout, frame count and texture agree. |
| A triangular fan cuts through the actor | Look for a missing sample or history carried across equip, attack, reversal or frame stall. |
| Glow survives but the body is empty | Disable accent lines. Check base fill opacity, texture alpha, failed texture load and cleanup lifetime. |
| One sword works and three fail | Compare each profile and renderer. A fix to a dormant mesh path leaves the active Trail unchanged. |

Save windup, peak and fade frames. Include the contested contact frame. A screenshot after the effect vanished says nothing about orientation.
