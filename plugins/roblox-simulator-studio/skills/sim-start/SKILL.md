---
name: sim-start
description: Front door for building a Roblox simulator like Throw a Sword, Cut Everything, Throw Food for Animals or any "one action, bigger numbers, collect pets, buy the next tool" game. Turns an idea into a one-sentence game, stamps a new project from a finished simulator of yours, gives the order of building and says which sim-* skill to use when. Use it whenever the user wants a new simulator, clicker, training, throwing, cutting, collecting or pet-income game, says "make a game like this", "another game like Throw a Sword", "start a new game", pastes a TikTok or Short of a simple Roblox game, or asks what is still missing in one.
---

# Start a simulator

These skills were made while building Throw a Sword, a published game. Its code is not part of this plugin. **The game folder** means your own project. File names such as `Layout.luau` or `Catalog.luau` show how that game was divided: use the same division in a new project, or map the names to the files you have.

## The shape of the game

Every game of this kind is the same loop:

1. One action that a five-year-old understands (throw, cut, hit, feed, dig).
2. The action goes as far as your power allows, and then it visibly stops. The thing that stopped you stays in view.
3. What you got through gives a random find (an animal) with rarity, size and mutation.
4. Finds stand on your plot and earn money every second.
5. Money buys the next tool. Training gives power.
6. Go to 2.

Write the new idea as one sentence before any code: "You ___ , and when you are too weak ___ ." If the second half is not funny or visible in a thumbnail, the idea is not ready. Throw a Sword: "You throw your sword down a canyon, and when it is too weak it gets stuck in the thing it could not cut."

Keep the loop and change the action, the things and the finds. Never copy names, pictures or menus of another game: build your own.

## Stamp the project

With no simulator of your own yet, create an empty Rojo project and follow the order below. If you have a finished one with the same layout, stamp the next game from it:

```
python scripts/new_game.py "<new folder>" "<Name>" --from "<finished game>" --port <free port>
```

It copies code, tests, tools and model scripts, sets every Robux item to id 0, clears the group and the place id, and writes a fresh `HANDOFF.md` with what still belongs to the old game. The old game is not touched. Give every game its own port. Pass `--place <id>` once the place exists, so Rojo cannot sync into the wrong game.

On Windows, use `py -3` where these skills say `python`, if `python` opens the Microsoft Store.

Then run the four gates from the new folder (`export PATH="$HOME/.rokit/bin:$PATH"` in Git Bash):

```
stylua --check src tests
selene src
lune run tests/economy.spec.luau
rojo build default.project.json -o art/check.rbxl
```

## Order of building

Build in this order, and play after each step. A later step never repairs an earlier one that is not fun.

| Step | Done when | Skill |
|---|---|---|
| 1. The action with grey blocks | It is fun without any reward | `sim-camera`, `sim-juice` |
| 2. Numbers | The simulated player never waits longer than planned | `sim-economy` |
| 3. Server and saves | Nothing important is decided on the client | `sim-server` |
| 4. The first location with real models | A screenshot sells the game | `sim-models`, `sim-map` |
| 5. Finds and plots | The first animal walks on the plot in the first minute | `sim-pets` |
| 6. Training | Standing still is entertaining | `sim-training` |
| 7. Interface | Works on a small phone and with a gamepad | `sim-ui` |
| 8. Robux items | Odds are shown, prices come from Roblox | `sim-shop` |
| 9. Later locations, events, admin panel | There is a reason to come back next week | `sim-liveops` |
| 10. Test and release | Every line of the checklist is ticked | `sim-testing`, `sim-release` |

More content comes last. Ten things that feel right beat a hundred that do not.

## Taste rules

These come from the owner's corrections to Throw a Sword. Change them if your game has another taste.

- As little interface as possible, but what is there is colourful and juicy. Money and power are at the bottom left.
- Never tell the player what the game can show. No floor text, no arches, no arrows, no hints that something can be cut.
- Everything big: objects are larger than the character, shops and boards are large, and nothing stands in the way.
- Space between things that belong to different players or have different jobs.
- Nothing floats without a reason. Nothing flickers. Nothing sticks out of its menu.
- Models are detailed, and every one is different. A new colour is not a new model.
- Cartoony and funny, not realistic and not dark. Popups are small while something repeats, and large only for a real reward.
- Big sounds (fanfare, homerun) only for real rewards. Music never changes by itself.
- The camera is calm. It never jumps, never goes through a wall, and has a setting that calms it more.
- Numbers may look larger than they are when the odds window says what they mean.
- It is monetized, but a player who never pays is not blocked anywhere.

## Working rules

- Files on disk are the truth for code. Never write scripts into Studio through the MCP, Rojo would overwrite them or they would be lost.
- Models and the map live in the place, not in Rojo. Save the place after building them.
- `HANDOFF.md` holds how to open the game, what costs time once, and what was never tested. Update it in the same session as the change.
- Do not mix styles or files of different games.
- The owner publishes. You can prepare everything up to that click.

## What these skills do not cover

Exact API behaviour (read the Roblox docs), trend research, and games of a completely different kind.
