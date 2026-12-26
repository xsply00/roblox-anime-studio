---
name: sim-liveops
description: Everything that keeps a Roblox simulator alive after launch - locations that open every week, 2X events on all servers, "admin abuse", an admin panel only for the owner, messages to all servers, leaderboards, claimable rewards, update planning and version notes. Use it whenever the user mentions updates, events, 2X, weekly content, countdown, admin panel, admin abuse, giving themselves money or power, announcements, global messages, leaderboards, codes, seasons, or "what should the next update be".
---

# After launch

Game folder: your project. The file names below are the ones from Throw a Sword, the game these skills were made from. Use them as a layout, or map them to your own files.

| File | Job |
|---|---|
| `src/shared/Catalog.luau` | Locations with their opening time |
| `src/shared/Event.luau` | 2X events: time left, factor |
| `src/server/Global.luau` | Messages, events and opened locations for all servers |
| `src/server/Admin.luau`, `src/client/UI/Admin.luau` | The owner's panel |
| `src/server/Boards.luau` | Leaderboards |
| `tests/event.spec.luau` | Plays events with three pretend servers |

## Weekly locations

The first six are open from the start. The others open one per week, on Saturday at 15:00 UTC (`FIRST` in `Catalog.luau` and one week each). They are finished and hidden in the game from the first day, so an update does not depend on somebody being awake.

Each location brings five objects, eight animals, ten swords, three dummies and a plot. `Catalog.last` keeps the shop from selling what belongs to a closed one. Players see that something comes next, with a countdown.

A further location: extend the lists in `Catalog.luau` at the end, then `sim-map`, `sim-models`, `sim-pets`, then a line in `tools/balance.py` (`sim-economy`). That is 10:00 in New York and afternoon in Europe. The clocks change on March 14, 2027 in America: check the hour for dates after it.

## 2X events

`Global.event` writes the end time into a DataStore and tells the other servers with MessagingService. A server that misses the message or starts later reads the store within a minute. Both are needed: messages get lost, and stores are slow.

The end stands in Workspace attributes (`EventCash`, `EventPower`, `EventLuck`), and both sides ask `Event.times`. An event multiplies with passes. A new press starts from now, it does not add up. The odds window counts a luck event.

## Admin panel

- Only the user ids in `ADMINS` in `src/server/Admin.luau`. The server checks it for every order. A hidden button is no protection.
- For one player or for everybody here: cash, power, sword, dummy, plot, lucky throws, luck, any animal, a fresh start. For all servers: a message, events, locations.
- Cash and power are typed ("5Qa"), because buttons with fixed amounts were too small later.
- A new order: one entry in `ORDERS` that takes the data and a number and clamps it, and one button in `UI/Admin.luau`.
- Outside of Studio it is real: it is saved and counts for the leaderboards.

## Messages

`Global.say` sends face, name and text to all servers. The text goes through Roblox's filter, has at most 120 letters, and there are 3 seconds between two of them. Never skip the filter, not even for the owner.

## Leaderboards

Three boards from `OrderedDataStore`: income, power, luck in one throw. Ten rows, updated every 90 seconds. The boards are large, and the text can be read from the path. Give each board one number that a player can be proud of. A board for the time played says nothing.

## What to do each week

1. Read the numbers on the Creator Dashboard first: how many leave in the first minute, how many come back the next day.
2. Fix what makes people leave before adding anything.
3. One visible thing per week (a location, an event, a mutation), announced in the game with its time.
4. Change the icon or the title only one at a time, or you will not know what worked.
5. Write down what changed and the version number in `HANDOFF.md`.

## Not tested yet

Events and messages between real servers have only run in the test. Try them once with two servers after publishing.
