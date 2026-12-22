---
name: anime-combat
description: "Design or debug melee timing, M1 chains, parries, hit registration and directional dashes in Roblox. Use for resolved outcomes and server authority."
---

# Make a combat beat testable

Trace input → equipped tool → server state → authored hit beat → shape in world space → eligible humanoids → result → feedback → recovery. Find where the first wrong value appears before changing the next layer.

## Write the move contract

For each action record startup, ordered active times, shape per beat, range, origin, facing rule, recovery, cancellation and next-input window. Pin the pose and visual cues to this clock. For a lane, explicitly distinguish the start from the center and half-width from total width. At four compass headings compare the actual overlap against the visual endpoints. A local forward vector and a global compass heading are different things.

- Let the server validate tool, living state, round eligibility, cooldown, facing and target. Give each move an identifier. At every delayed impact recheck actor, weapon and identifier. Deduplicate victims within a beat, allow the next intended beat to hit again.
- Distinguish a miss, guard, timely parry, guard break and trade where supported. Test a defender facing away and a late guard. The parry showcase separates bar changes and clashes. Add those mechanics only when requested.
- For chains, trace client request time, server acceptance, previous recovery end, chain expiry and weapon identity. If 1-2-3-4 becomes 1-2-1-2 once, replay just before and after the boundary. Preserve the failing case even when a faster replay passes.
- For dash, resolve planar movement intent with a facing fallback. Validate travel against blockers and cooldown. Check the path during movement and stop at a safe offset. Interrupt on death and round reset. Move wind along actual velocity. Spawn dust only near a sampled surface. Treat damage and invulnerability as separate design choices.

## Checks

Use distinct stationary, attacker, parry and trade targets. Record health deltas and server outcomes for inside, outside, edge, overlapping limbs, two victims, interruption and equipment change. Test the normal input path as well as direct events. Compare a second client under latency when available. Never infer hit timing from a flash or grant damage from a local particle.
