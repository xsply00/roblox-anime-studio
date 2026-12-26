---
name: sim-shop
description: Robux items and shops of a Roblox simulator - game passes, developer products, starter pack, luck boosts and lucky throws, odds windows, receipts that never get lost, prices read from Roblox, in-game shops for swords and upgrades, and the reward for joining the group. Use it whenever the user mentions monetization, Robux, passes, products, VIP, prices in Robux, shop, starter pack, paid luck, odds, "bought it and got nothing", group reward, likes, ads, or wants something new to sell.
---

# Shop and Robux

Game folder: your project. The file names below are the ones from Throw a Sword, the game these skills were made from. Use them as a layout, or map them to your own files. Before adding or changing anything that costs Robux, read the official Roblox pages on paid random items and purchases again, because the rules change. The rules here were last checked on December 26, 2026.

| File | Job |
|---|---|
| `src/shared/Products.luau` | Everything sold for Robux |
| `src/shared/Passes.luau` | What the passes do |
| `src/server/Money.luau` | Receipts and pass ownership |
| `src/client/UI/Shop.luau` | The Robux shop and the sword shop |
| `src/client/UI/Menus.luau` | The odds window |
| `src/client/Gift.luau` | The group reward |

## Two shops

The button opens only the Robux shop. Swords are bought in the world, at the smithy: the window opens when the player steps into the half circle and closes when they step out. Dummies and plots are bought on boards at the plot. This keeps the screen empty and gives the plaza a purpose.

## Sell what helps, not what blocks

What works for this kind of game: double cash, double power, luck, automatic training, more room, a cheap starter pack once, packs of the special action, cash and power packs.

- Packs are measured in time: `Give.Cash` is seconds of the player's own income with a `Floor` for beginners. They are then worth the same on the first and on the hundredth day.
- `Income` stays without the running event, so a pack never promises more than arrives.
- Nothing may skip the game. Power alone does not help without the sword (see `sim-economy`).
- When the special action is used up, its button opens the shop at that item (`Shop.point`). That is the only push. No window opens by itself.

## A new item

1. Add it to `Products.luau` with `Id = 0`. While the id is 0, only the owner sees it and can try a pass for free.
2. Define what it does: a product through `Give`, a pass in `Passes.luau`. Shop text and server use the same `Give`, so they cannot disagree.
3. Set `Lucky = true` when it changes random results in any way.
4. The user creates it on the Creator Dashboard (or asks you to, with name and price) and you enter the id.
5. The price on the button always comes from `GetProductInfoAsync`. Never write a number of Robux into the code: prices differ between countries.

## Receipts

`Money.luau` has the only `ProcessReceipt`. A second one anywhere replaces it without a warning. The grant and the purchase number are written in the same save, and `PurchaseGranted` is returned only after that save worked. If the player is gone or the save fails, the answer is `NotProcessedYet` and Roblox asks again. Never grant from the client or when the window closes.

Pass ownership is asked with retries. An error is not a "no".

## Paid luck

- The odds window shows every result with its chance, adds up to 100 %, uses the same function as the roll (`Economy.odds`), and changes live while a boost runs.
- The button says ODDS, not just "i".
- `Money.luau` asks `PolicyService`. Until it answers, and when it fails, the player counts as restricted (`Restricted`). Then lucky items are hidden and the server refuses them.
- No coin flips, no double or nothing.
- The game needs the answer "paid random items" in the maturity questionnaire.

## Group and likes

A game can see whether a player is in the group, and it can open the join window. It cannot see likes, and it has no window for them. So the reward is tied to the group, and the like is only a friendly request on the sign. Do not write "like to get a reward". The reward is income time plus power (`Economy.GroupGift`), once per player. `Economy.Group` 0 hides the sign in the live game.

## Check it

- Studio buys for free: test every product twice, one of them while leaving.
- Set a pass to owned and to not owned, and look at the shop.
- Test as a restricted player: no lucky item anywhere.
- Real purchases run only in the published game. If nobody made one, say so.
