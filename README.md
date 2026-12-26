# Roblox Anime Studio

A Claude Code marketplace with two plugins of 14 skills each:

- **roblox-anime-studio** for original Roblox sword games, from blocking an R6 attack to confirming a server hit with two clients.
- **[roblox-simulator-studio](plugins/roblox-simulator-studio/README.md)** for one-action simulators (throw, cut, train, collect), from the idea to the weekly update.

The plugins provide workflows and a few helper scripts. Access to Studio, Blender and the game files comes from your own setup.

## Install

Use a GitHub account with read access to this repository. In Claude Code, run each command separately.

```text
/plugin marketplace add https://github.com/xsply00/roblox-anime-studio.git
/plugin install roblox-anime-studio@roblox-anime-marketplace
/plugin install roblox-simulator-studio@roblox-anime-marketplace
```

For a local installation, extract the ZIP first if needed. From the directory containing the `roblox-anime-studio` folder, run these commands in a terminal.

```sh
claude plugin marketplace add ./roblox-anime-studio
claude plugin install roblox-anime-studio@roblox-anime-marketplace
```

Open a fresh Claude Code session. Try `/roblox-anime-studio:video-study` with a clip or `/roblox-anime-studio:slash-vfx` with an attack screenshot. See [Claude Code's marketplace guide](https://code.claude.com/docs/en/plugins/create-marketplace).

## Simulator skills

Start with `/roblox-simulator-studio:sim-start` and one sentence about the game.

| Skill | What it covers |
| --- | --- |
| [sim-start](plugins/roblox-simulator-studio/skills/sim-start/SKILL.md) | Turn an idea into a one-sentence game, set up the project, follow the order of building. Start here. |
| [sim-economy](plugins/roblox-simulator-studio/skills/sim-economy/SKILL.md) | Prices, power, income, rarity, luck and mutations, balanced with a simulated player. |
| [sim-models](plugins/roblox-simulator-studio/skills/sim-models/SKILL.md) | Voxel swords, giant objects that can be cut open, dummies and plots, written as Python for Blender. |
| [sim-pets](plugins/roblox-simulator-studio/skills/sim-pets/SKILL.md) | Animals with rigs and animations, mutations with their own models, index. |
| [sim-map](plugins/roblox-simulator-studio/skills/sim-map/SKILL.md) | Lane, locations, plaza, plots, sky and light. Includes a check for flickering faces. |
| [sim-ui](plugins/roblox-simulator-studio/skills/sim-ui/SKILL.md) | HUD, shop, inventory, index, settings and messages for phone, PC and gamepad. |
| [sim-camera](plugins/roblox-simulator-studio/skills/sim-camera/SKILL.md) | Flight, training, reveal and cutscene cameras that never jump or enter a wall. |
| [sim-juice](plugins/roblox-simulator-studio/skills/sim-juice/SKILL.md) | Effects, outlines, sounds and the size of a reward. |
| [sim-training](plugins/roblox-simulator-studio/skills/sim-training/SKILL.md) | Dummy, moves, bubbles and leaving on purpose. |
| [sim-server](plugins/roblox-simulator-studio/skills/sim-server/SKILL.md) | Server authority, saves, old saves and limits. |
| [sim-shop](plugins/roblox-simulator-studio/skills/sim-shop/SKILL.md) | Passes, products, odds and the group reward. |
| [sim-liveops](plugins/roblox-simulator-studio/skills/sim-liveops/SKILL.md) | Weekly locations, 2X events, admin panel, leaderboards. |
| [sim-testing](plugins/roblox-simulator-studio/skills/sim-testing/SKILL.md) | Headless checks, playtests, phone view. Includes checks for interface fit and camera jumps. |
| [sim-release](plugins/roblox-simulator-studio/skills/sim-release/SKILL.md) | Scan for foreign scripts, checklist before publishing, icon and thumbnails. |

## Anime skills

| Skill | When to use it |
| --- | --- |
| [video-study](plugins/roblox-anime-studio/skills/video-study/SKILL.md) | Turn local Roblox tutorials, silent builds and combat clips into timestamped observations, original design decisions and reproducible tests. |
| [anime-combat](plugins/roblox-anime-studio/skills/anime-combat/SKILL.md) | Design or debug melee timing, M1 chains, parries, hit registration and directional dashes in Roblox. Use for resolved outcomes and server authority. |
| [r6-animation](plugins/roblox-anime-studio/skills/r6-animation/SKILL.md) | Author Roblox R6 sword, punch, NPC and full-body movement in Blender or Eclipse Animator. Fix stiff posing, weapon lag, planted slams and broken spins. |
| [sword-design](plugins/roblox-anime-studio/skills/sword-design/SKILL.md) | Create original anime sword silhouettes and complete themed move sets. Covers modular Blender weapon builds, grip alignment, gameplay identity and roster replacement. |
| [slash-vfx](plugins/roblox-anime-studio/skills/slash-vfx/SKILL.md) | Fix inward streaks, jagged corners, empty slash bands, incorrect trail lifetimes and black texture rectangles in Roblox attacks. |
| [anime-vfx](plugins/roblox-anime-studio/skills/anime-vfx/SKILL.md) | Build anime skill effects in Roblox and VFX Studio, including body auras, explosions, hit sparks, heavy ground cuts and particle cleanup. |
| [awakenings](plugins/roblox-anime-studio/skills/awakenings/SKILL.md) | Design a distinct sword awakening, in-world weapon retrieval, transformation and ultimate payoff with atmospheric VFX and safe interruption. |
| [camera-direction](plugins/roblox-anime-studio/skills/camera-direction/SKILL.md) | Plan and troubleshoot Roblox camera choreography for combat, intros, awakenings and cutscenes, including camera recovery and phone framing. |
| [environment](plugins/roblox-anime-studio/skills/environment/SKILL.md) | Build modular Roblox landscapes, Japanese lanes, shrine courtyards, trees and cloud banks from Blender and Studio assets. Use for architecture, terrain and foliage. |
| [lighting](plugins/roblox-anime-studio/skills/lighting/SKILL.md) | Tune Roblox anime skies, storms, rain, fog, atmospheric light, night readability and local cinematic weather. Diagnose flat shafts, atlas squares and washed-out effects. |
| [arena-design](plugins/roblox-anime-studio/skills/arena-design/SKILL.md) | Plan and test distinct last-survivor Roblox arenas for actual movement speed, camera reach, player count, spawn fairness and mobile performance. |
| [rounds-and-bots](plugins/roblox-anime-studio/skills/rounds-and-bots/SKILL.md) | Debug Roblox last-player-standing rounds, spawning, intermissions, server admin map queues and AI sword duelists. Use for instant lobby returns or NPC combat mismatches. |
| [playtesting](plugins/roblox-anime-studio/skills/playtesting/SKILL.md) | Capture gameplay evidence in Roblox Studio. Use to reproduce visual glitches, verify animated attacks, test camera cleanup and distinguish static checks from multiplayer playtests. |
| [roblox-workflow](plugins/roblox-anime-studio/skills/roblox-workflow/SKILL.md) | Coordinate Roblox Studio MCP, Rojo, Blender, Eclipse Animator and VFX Studio across multiple projects. Use for wrong-place safeguards, asset handoffs and version checkpoints. |

## Example workflow

For a slam that slides through the ground, use **video-study** to locate the first contact and release frames. Use **r6-animation** to constrain the grip through the hold, **anime-combat** to align the server hit, **anime-vfx** for the seam and debris, then **playtesting** to capture the planted pose and recovery from both clients. If an effect reads sideways, isolate one layer with **slash-vfx** before touching the texture.

The [lesson index](plugins/roblox-anime-studio/skills/video-study/references/lessons.md) separates observations from techniques to try. The optional script of the anime plugin requires Python 3, ffmpeg and ffprobe. It reads a local video and writes a new contact sheet. No media, private paths, live connections, credentials or automatic hooks are distributed. This package is prepared for personal use. Public distribution and licensing are separate decisions.
