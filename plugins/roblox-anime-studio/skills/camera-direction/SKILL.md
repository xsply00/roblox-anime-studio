---
name: camera-direction
description: "Plan and troubleshoot Roblox camera choreography for combat, intros, awakenings and cutscenes, including camera recovery and phone framing."
---

# Direct the viewer's attention

When translating editor footage, establish the actor root as the shot reference where appropriate, verify animation event names and ensure marker handlers are connected before playback. Distinguish an authored camera key from a script-triggered burst or subtitle. For each shot specify who owns the camera, what the eye should track, the actor-relative eye and aim points, lens, timing, entry, exit and interruption. Keep short combat feedback separate from cinematic control.

## Build the shot

- Start at the normal gameplay camera and find the actor's screen silhouette. Track the hip or chest for a whole-body move. Blend toward a point between the hand and summoned weapon during retrieval. Look slightly ahead when a projected strike travels out of frame.
- For a heavy impact, begin low and off-axis to show the blade traveling down. Let the pose arrive before the brief camera response. Hold through extraction. For a rising move, introduce height through a descending camera and a visible horizon. For a crosscut, move laterally while keeping the target readable.
- For an opening storm, establish altitude, follow the fall, cut to ground contact, allow a recovery pose, reveal the embedded sword, then frame the struggle and release. Keep recognition and effort visible. Test replay as well as first spawn.
- Prefer eased eye and target paths. Maintain a stable up direction through flips. Keep camera collision clear of roof edges and trim. Check the narrowest frame with UI visible. Reserve shake, focus, exposure and roll for beats with a reason. Support reduced motion and restrained flashes.

## Return control

Track the actual camera reference, subject, camera mode, field of view, focus, control and HUD ownership. Avoid frame callbacks fighting the default camera. Unbind on every exit. If the actor has respawned use the new valid subject. Blend back to a safe current view. An earlier scene ending must not tear down the new scene.

Capture before the shot, just before contact, at the relevant effect peak, during recovery and after control returns. Check that input works, the horizon settles, character visibility is restored, and a nearby observer retained their own camera.
