---
name: r6-animation
description: "Author Roblox R6 sword, punch, NPC and full-body movement in Blender or Eclipse Animator. Fix stiff posing, weapon lag, planted slams and broken spins."
---

# Choreograph body and blade together

Inspect the actual rig, joint order, weapon socket, blade edge, local tip, rest axes, preview timebase and runtime pose writer. A default dummy can hide grip and accessory problems. Keep a working copy of the source rig. In Eclipse use the exposed help and command descriptions, group compatible key edits and sample the result. Translate Moon Animator tutorials into pose and timing decisions, independent of editor UI.

## Block a readable chain

1. Pose guard, opposing windup, pass, contact, overshoot, settle and the next guard. Look from above to check travel and from behind to check readability. Head and support hand should counter the action. Keep the planted foot stable while the hip changes level.
2. Drive the hips and torso before the shoulder. Stagger the hand and weapon. A greatsword can sink during the load and carry the wrist after the torso brakes. A rapier recovers down its line. For a punch keep the non-striking hand useful. Vary height, approach and recovery across four attacks.
3. Space keys tightly through acceleration and farther apart through holds. Inspect tangent overshoot at contact. Preserve signed angles through spins, distribute rotation over the takeoff and pass, and bracket inversion with intermediate keys. A full-turn endpoint alone can interpolate to no turn at all.
4. Pose the sword through the same grip chain as the rig. In local joint terms the child follows parent × C0 × Transform × inverse(C1). Check that the cutting edge faces tangential velocity. When the runtime offsets the torso visually, keep the server collider and visual displacement distinguishable.

## Planted impact

Raycast the intended tip approach, excluding the actor and effects. On a valid ground beat cache contact and blade axis in world space, stop forward travel, allow the shoulders to settle, extract along the insertion axis, then release into recovery. On moving ground retain a contact relative to its support. Release on interruption, teleport, equip change or loss of support. A free swing gets follow-through. A buried blade cannot sweep sideways.

For a concrete test, a 1.48 s finisher can strike at 0.73 s and hold to about 0.93 s. Sample before takeoff, inversion, apex, impact, hold and extraction. Verify negative torso up-vector Y for a flip, stable tip displacement during hold and no second ground crossing. Match authored timing to the project's hit clock.

## Verify the runtime

Check exported duration and keyed channels before trusting a file. Compare preview, imported action and live playback. Inspect duplicate modules, Animator tracks or late joint writers if a correct preview disappears in game. Test the same motion on an NPC, interrupt it and queue the next action. Record whether the result was an editable clip, a baked track or procedural poses.
