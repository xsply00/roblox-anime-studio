# Roblox Simulator Studio

14 skills for Roblox simulators with one action, growing numbers, collected animals and the next tool to buy. They were written while building Throw a Sword and hold what worked there, what did not, and why.

## Choose a skill

| Skill | What it covers |
| --- | --- |
| [sim-start](skills/sim-start/SKILL.md) | Turn an idea into a one-sentence game, set up the project, follow the order of building. Start here. |
| [sim-economy](skills/sim-economy/SKILL.md) | Prices, power, income, rarity, luck and mutations, balanced with a simulated player. |
| [sim-models](skills/sim-models/SKILL.md) | Voxel swords, giant objects that can be cut open, dummies and plots, written as Python for Blender. |
| [sim-pets](skills/sim-pets/SKILL.md) | Animals with rigs and animations, mutations with their own models, index. |
| [sim-map](skills/sim-map/SKILL.md) | Lane, locations, plaza, plots, sky and light. Includes a check for flickering faces. |
| [sim-ui](skills/sim-ui/SKILL.md) | HUD, shop, inventory, index, settings and messages for phone, PC and gamepad. |
| [sim-camera](skills/sim-camera/SKILL.md) | Flight, training, reveal and cutscene cameras that never jump or enter a wall. |
| [sim-juice](skills/sim-juice/SKILL.md) | Effects, outlines, sounds and the size of a reward. |
| [sim-training](skills/sim-training/SKILL.md) | Dummy, moves, bubbles and leaving on purpose. |
| [sim-server](skills/sim-server/SKILL.md) | Server authority, saves, old saves and limits. |
| [sim-shop](skills/sim-shop/SKILL.md) | Passes, products, odds and the group reward. |
| [sim-liveops](skills/sim-liveops/SKILL.md) | Weekly locations, 2X events, admin panel, leaderboards. |
| [sim-testing](skills/sim-testing/SKILL.md) | Headless checks, playtests, phone view. Includes checks for interface fit and camera jumps. |
| [sim-release](skills/sim-release/SKILL.md) | Scan for foreign scripts, checklist before publishing, icon and thumbnails. |

## What you need

Claude Code, Roblox Studio with its MCP server, Rojo for code, and Blender for models. The Python scripts need Python 3 and numpy. Checks named `*.luau` run in Studio in Edit mode or in a playtest and change nothing.

The game itself is not part of this plugin. File names in the skills show how it was divided. `sim-start/scripts/new_game.py` copies a finished simulator of yours that has the same layout.
