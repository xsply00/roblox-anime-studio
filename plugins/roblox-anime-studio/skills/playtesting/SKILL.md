---
name: playtesting
description: "Capture gameplay evidence in Roblox Studio. Use to reproduce visual glitches, verify animated attacks, test camera cleanup and distinguish static checks from multiplayer playtests."
---

# Capture the event the player reported

Write a short reproduction with place, avatar, tool, move, map, camera, inputs, current quality, expected outcome and failure signal. Match the user's skin and rig when a silhouette or socket matters. Check actual character loading, accessory offsets, head scale and any replacement character before blaming the animation.

## Before changing code

Verify the correct place and active model. Compare source, Edit and live client. Count every sibling with the same name as a required module. A duplicate animation module once kept a new frontflip upright. Compare the loaded pose against the intended one. A restarted test can change which copy wins. Preserve an older copy outside the active lookup path if authorized.

## Capture protocol

- Inspect the authored hit clock. Trigger one action on a fresh actor. Capture anticipation, peak, confirmed contact and the cleared frame. If the tool is slow, capture a video or repeat the move with a calibrated delay. Discard frames that missed the effect. Do not silently substitute concept art.
- For a frontflip sample torso up-vector Y, peak torso displacement, grip alignment, tip clearance and hold duration. A negative up-vector Y shows inversion. A full spin also needs a continuous turn and controlled landing.
- For slashes compare the active renderer, character orientation, opposite sweep and low frame rate. For a cinematic compare owner and observer, skip and death, camera subject and UI before and after. Count leftover attachments and callbacks across several cycles.
- For combat compare server acceptance, victim health and observer feedback. Directly invoking the action can isolate runtime logic but bypasses real input, UI, device bindings and some timing. Verify those separately.

## Report

List the build, exact cases passed, failed or skipped, and evidence paths. Distinguish source checks, generated builds, solo play, live multiplayer and mobile device measurements. A narrow viewport checks framing only. Include intermittent failures even after a successful retry. Stop only the play session you own.
