---
name: lighting
description: "Tune Roblox anime skies, storms, rain, fog, atmospheric light, night readability and local cinematic weather. Diagnose flat shafts, atlas squares and washed-out effects."
---

# Light the play space in layers

Capture the same normal camera in clear weather, during the storm and during the brightest ability. Identify the light source and the protected area around each fighter. Preserve the existing environment and note which controller owns each setting.

## Build the baseline

Set the sky and time first. Work through shadow direction, ambient fill, exposure, distant atmosphere, cloud color and coverage, then restrained grading and bloom. Keep bright accents on action and landmarks. For overcast daylight, soften direct sun, cool the fill and mute the far horizon together. A sunny sky under opaque rain produces contradictory cues. Inspect the floor at dash speed.

## Weather recipe

- Separate far rain, near readable streaks, ground splash and low mist. Offset the emitter footprint with wind. To cover horizontal motion, allow for lateral travel during the drops' lifetime. Avoid a visible rectangular edge.
- Sample roofs and actual ground. Suppress near rain indoors, fade exterior audio at shelter and spawn a small splash where a drop should end. Never wrap the player's face in clouds. Budget local casts and reuse probes.
- For a splash atlas preview a single frame, then sequence the grid with compatible lifetime, orientation and transparency. A full grid on a quad usually indicates a mismatched sheet. The weather lesson near 6:41 shows a splash sheet. A project-specific ID correction belongs with that project.
- Treat lightning as a distant localized event. Vary delay and strength. Give brief flashes an accessible lower-intensity option. Let exposure settle before another flash.

## Volumetric look

The lighting tutorial compares beam-based volume approximations across trees and colored lights. Use depth cues and soft gradients. Test with lateral movement and occluders. If a sheet turns with the camera, edges cut through walls or repeated layers look like a slideshow, reduce its angular coverage, break up or remove the approximation. A few useful lights and distance haze can carry more depth than many transparent planes. Describe the method honestly.

Snapshot only the settings a cinematic changes. Keep local weather behind or below the action, separate from gameplay weather. On skip or death restore the previous owner, enabled flags and intensities. Test indoor transitions, two simultaneous abilities and low quality.
