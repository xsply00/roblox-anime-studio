---
name: sim-economy
description: Balance and extend the economy of a Roblox simulator - power, tools, training, income, prices, rarity, size, mutations, luck, offline-safe formulas - with a simulated player instead of guessing. Use it whenever the user talks about balance, prices, "too fast", "too slow", "too grindy", progression, how long until X, drop chances, odds, "1 in" numbers, luck multipliers, mutations, rarities, rewards that should scale with income, big number formats (K, M, Qa), or adds swords, dummies, plots, animals or locations that need numbers.
---

# Economy

Game folder: your project. The file names below are the ones from Throw a Sword, the game these skills were made from. Use them as a layout, or map them to your own files.

| File | What it is |
|---|---|
| `tools/balance.py` | Decides how long things take. Writes `src/shared/Numbers.luau` |
| `src/shared/Numbers.luau` | Generated. Never edit it by hand |
| `src/shared/Economy.luau` | Every rule and formula. No Roblox calls, so a test can run it |
| `src/shared/Format.luau` | Numbers as text and text as numbers |
| `tests/economy.spec.luau` | Proves the rules, and prints how long the game takes |

## Decide time, not numbers

Do not type prices. Say how many seconds a player should need for each new object, and let the script find the numbers:

1. `TARGET` in `tools/balance.py` is the list of seconds per object: 9, 40, 90, 150, 240, then minutes.
2. The script plays the game with simulated players and derives `Need` (what an object asks for), `Income`, `Gain` (one training hit), `Cap` and `Prices`.
3. A price is a share of what the player earns in that gap: 0.36 for swords, 0.42 for dummies, 0.55 for plots. Each price is at least 1.15 times the one before.
4. It prints the target next to the fastest, middle and slowest of 20 players. When the middle is far from the target, change the target or a share, not a single price.

The first five minutes matter most. The first throw always cuts the first object and gets stuck in the second, so the player sees both halves of the game at once. The test checks this. Keep it.

## Rules that keep it from breaking

- Tool and power work together: `held = min(force, (power / StartPower) ^ Grip)` with `Grip` 0.5. The best sword in an untrained hand is no better than a cheap one, so buying cannot skip training. The same line stops a paid power pack from skipping swords.
- Every new location earns more than the one before, even with a common find. The test checks this.
- Rewards that must stay interesting are measured in time, not in money: "one hour of your income" (`Economy.GroupGift`), "20 seconds of income" for selling (`SellSeconds`). Give them a floor for beginners.
- A full bag sells the weakest animal instead of refusing the new one (`Economy.add`).

## Rarity

- `Sections` is the chance for each rank inside a location: 0.75, 0.2, 0.045, 0.0045, 0.0005.
- `Bands` is the size: NORMAL 80 %, BIG 14 %, LARGE 4.5 %, HUGE 1.2 %, GIANT 0.25 %, TITANIC 0.04 %, COLOSSAL 0.01 %. Income grows with size to the power 1.8.
- `Mutations` multiply income: GOLD 1 in 15, DIAMOND 1 in 60, TOXIC 1 in 150, LAVA 1 in 400, RAINBOW 1 in 1,000, GALAXY 1 in 4,000. The order is stored in saves, so new ones go at the end of the list.
- `Economy.odds` and `Economy.roll` are one system: the window that shows the chances and the server that rolls call the same function. Never write a second table for display.
- Luck serves the rarest first and gives the commonest what is left. More luck can then never make something rare less likely.

"1 in 90,000" is `Economy.oneIn`: the chances for rank, size and mutation multiplied. It is the number players share, so show it large.

A counter may show larger numbers than the system uses (`Format.LuckPoints` shows 15X for the normal chance), as long as twice the number is twice the luck and the odds window says what is normal.

## Add something

1. Names go into `Catalog.luau` (see `sim-liveops` for locations).
2. Add a time per new object to `TARGET`, run `python tools/balance.py`.
3. Run `lune run tests/economy.spec.luau` and read the times it prints.
4. When a constant in `Economy.luau` changes, change the same one in `balance.py`. The test fails when they differ.

Things already in saves keep their number: `Economy.animal` and `Economy.home` translate between the saved number and location plus rank. Never renumber, only append.

## Large numbers

`Format.short` gives at most five characters and a letter (K, M, B, T, Qa, Qi …). `Format.parse` reads what people type: "5Qa", "2,5 qa", "1,000,000". Numbers are floats: above about 9 quadrillion a plain +1 does nothing, so gains have to grow with the level. `Admin.luau` stops at 1e30.

## Going deeper
