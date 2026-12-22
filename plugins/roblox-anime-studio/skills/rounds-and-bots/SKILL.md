---
name: rounds-and-bots
description: "Debug Roblox last-player-standing rounds, spawning, intermissions, server admin map queues and AI sword duelists. Use for instant lobby returns or NPC combat mismatches."
---

# Reproduce the full round boundary

Separate the lobby, physical arena, entrants, live combatants, spectators and training rigs. Track a round identifier and a character lifetime separately. A bot represented by a Model and a human represented by a Player need a shared resolver for current model, root, humanoid and alive state.

1. Capture the server phase, eligible roster, actual live count, selected map, root availability and spawn transforms before and after the first winner check. A lone entrant can win instantly. A desired bot count can differ from living bots. A missing character during load can empty the roster for one tick.
2. Resolve a valid arena and safe spawn for each entrant. Confirm a floor exists, face inward, clear stale velocity and account for streaming. Count only eligible entrants. Decide explicitly how late joiners, ties, disconnects, respawns and timeouts work.
3. Use server-side admin checks and a validated allowlist of map IDs. A queued choice should apply once. Preserve the current round. Exercise invalid selections, cancellation, missing maps and repeated queue changes.
4. Keep a single result and cleanup path. Invalidate delayed death and respawn callbacks by round ID. Disconnect old listeners. Prevent cleanup from teleporting a newly started round. Avoid choosing an arbitrary survivor at timeout.

## Duelists

Use the project's rig, tool contract and shared action events. Distinguish a cosmetic dummy from a live combatant. Check anchoring, root ownership, humanoid health, script inheritance and whether the client listens for bots joining after startup. Acquire targets across the arena, throttle reconsideration and move toward reachable positions. Resolve line of sight and reach at each hit. Keep weapon weights, cooldowns and parry rules auditable. A visual replay with a range-only damage shortcut is a prototype.

Test a stationary target, attacker and parry dummy separately. Run one human alone, one human plus a bot, two humans, a death during transit, a disconnect during combat, simultaneous elimination and consecutive rounds. Report which were observed and which remain untested.
