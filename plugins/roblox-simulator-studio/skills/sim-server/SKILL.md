---
name: sim-server
description: Server side of a Roblox simulator - who decides what, remotes, rate limits, player state as attributes, saves with session lock, migrations of old saves, and code all servers share. Use it whenever a feature adds a remote, a purchase with in-game money, a reward, a new saved value or a setting, when the user mentions cheaters, exploits, dupes, lost progress, "my save is gone", double purchases, resetting saves, DataStore, MessagingService, or when something works in Studio but not in the live game.
---

# Server and saves

Game folder: your project. The file names below are the ones from Throw a Sword, the game these skills were made from. Use them as a layout, or map them to your own files.

| File | Job |
|---|---|
| `src/server/Main.server.luau` | The only server script that runs by itself. All decisions |
| `src/shared/Net.luau` | The list of all remotes. The server creates them, the client waits for them |
| `src/server/PlayerData.luau` | Loading, checking, locking, saving |
| `src/server/Money.luau` | Robux purchases (see `sim-shop`) |
| `src/server/Global.luau` | What all servers share (see `sim-liveops`) |
| `src/client/State.luau` | The client reads the player's state from attributes |

## Who decides

The client says what the player wants. The server decides what happens and answers with the result. The client then plays that result as a film.

- Throw: the client sends only the moment of the tap. The server works out the depth, rolls the animal, saves it, and returns everything. The flight on screen is a show of a finished result, so leaving in the middle loses nothing.
- Hit: the client sends "hit" without a number. The server counts how many per second are possible, checks that the character stands at its own ring, and adds the power itself.
- Buy: the client sends the kind and the level it wants (`Net.Buy`). The server sells only exactly the next level. A double click buys once.

## A new remote

1. Add a line to the table in `Net.luau`: name and class. Use a RemoteFunction only when the client needs the answer, an UnreliableRemoteEvent for things that are only for show.
2. On the server check in this order: is the player's data loaded, is every argument of the right type, is every number finite (`finite` in `Main.server.luau`; NaN passes every comparison), is it possible at this place and this moment, is it too often.
3. Never take a price, a reward, a position or a chance from the client.
4. Change the data, then call `show`, which writes all state to the attributes of the player.

## State as attributes

`show` writes money, power, levels and animals to attributes of the Player. The client uses `State.get` and `State.watch`. There is no second path that can disagree. Animals are packed into one text by `Economy.pack` and `Economy.unpack`, because an attribute cannot hold a table.

`State.hold` keeps animals, bag, best and income back until the flight is over. Without it the interface shows the find before the film does.

## Saves

`PlayerData.luau` does the following. Keep all of it:

- `UpdateAsync` with a session lock (`LOCK_SECONDS` 150, `TRIES` 6), so two servers never write the same player.
- `clean` checks and repairs every value of a loaded save. A broken value becomes a default, it never stops the player from joining.
- When loading fails, the player is sent off with a friendly text. Playing on an empty save would overwrite the real one.
- Saves every 60 seconds, on leaving, and in `BindToClose`.
- The last 40 receipt numbers are stored with the grant, so a purchase cannot count twice.
- In Studio a different store is used (`PlayerData_Studio`), and nothing is saved while `TestSave` is set.

### A new saved value

1. Give it a default in `PlayerData.new`, and check it in `clean`.
2. Think about old saves: they do not have it. What should a player see who played yesterday? In Throw a Sword a save without `steps` had its index rewards already, so `clean` counts them as claimed. Without that rule every old player would have been paid twice.
3. Never change what an existing value means. Add a new one.
4. Test with an old save: set `TestSave` to a text without the new field (see `sim-testing`).

Changing the name of the store resets everybody. Never do that without the user asking for exactly that.

## Before you call it done

- Two fast clicks, a click while leaving, a click with too little money.
- An argument that is a table, a text, NaN, a negative number.
- A second player: whose plot, whose dummy, whose animals.

Real saves only run in a published game with API access on, so say clearly when that was not tested.
