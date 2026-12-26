---
name: sim-ui
description: Build and fix the interface of a Roblox simulator in the colourful cartoon style of Throw a Sword - HUD, buttons, shop with spinning models, inventory and hotbar with dragging, index, settings with sliders and switches, messages at the top, prompts - for phone, PC and gamepad. Use it whenever the user mentions UI, menu, button, HUD, shop window, inventory, hotbar, settings, slider, icon, notification, toast, popup, "looks modern", "looks AI", "too much text", text cut off, things sticking out of a menu, or something that is too small or off screen on a phone.
---

# Interface

Game folder: your project. The file names below are the ones from Throw a Sword, the game these skills were made from. Use them as a layout, or map them to your own files. Interface code is in `src/client/UI`.

| File | Holds |
|---|---|
| `Kit.luau` | All building blocks. Everything is made from it |
| `Hud.luau` | Money, power, the main button, side buttons, messages |
| `Menus.luau` | Opens and closes windows, settings, odds |
| `Shop.luau`, `Index.luau`, `Bag.luau`, `OnPlot.luau`, `Admin.luau` | One window each |
| `Banner.luau`, `Bubbles.luau` | The reveal of a find, the training bubbles |
| `Show.luau` | A model in a ViewportFrame |

## The style

- As little as possible on screen. Money and power bottom left, one large main button at the bottom, a few icon buttons at the side. If a button is not needed right now, it is not there.
- Colourful and thick: a gradient from light to dark, a dark outline in `Kit.Ink`, a shadow below, round corners, FredokaOne. The palettes are Green, Blue, Red, Orange, Purple, Pink, Yellow, Teal, Grey and Dark.
- Green is the main action (THROW, BUY). Red closes. Grey means "you have it".
- Icons before words. A label is one or two words in capitals.
- It moves: a button gets smaller when pressed, new things pop in (`Kit.pop`), important ones shine or breathe (`Kit.shine`, `Kit.breathe`, `Kit.sparks`). One moving thing at a time.
- The inventory is plain and dark, because the animals are the colour. The shop is colourful.
- No thin lines, no glass, no small grey text, no long sentences.

## Build a window

1. Copy the closest file. `Kit.panel` gives the window with head, title and close button. `Kit.scroll` gives a list, `Kit.card` a card, `Kit.button`, `Kit.slider`, `Kit.switch` and `Kit.tile` the parts.
2. Register it in `Menus.luau`, so only one window is open and B closes it on a gamepad.
3. Read the state with `State.get` and `State.watch`. Never keep a second copy.
4. Every action asks the server. Show the answer, not the hope.

Sizes: `Kit.screen` and `Kit.scale` draw everything for a height of 760, or 540 on a phone, and scale it. Work in those units and never in pixels of your own screen. A window fills at most 95 % of the width and 88 % of the height.

## Mistakes that happened

- **Never rotate a window.** Roblox does not clip inside a rotated frame, so list buttons stick out. `Kit.show` only scales.
- **Messages.** `Hud.toast` shows one after another. A message about something that can change needs the last argument `still`, or it appears when it is long over. A message shows the real thing (the sword, the dummy), not a general icon. Players who can buy four things need one message, not four.
- **Pictures** that are completely outside the screen are not drawn, so they load too late. Leave 2 pixels inside.
- **Many ViewportFrames** turn choppy at low graphics. Turn only what is visible.
- **Text** needs room for the longest value: "999.9Qa", "SUNFLOWER LION". Use text scaling with an upper limit.
- **Prices** in Robux come from Roblox at runtime (`sim-shop`).

## Phone, PC and gamepad

Every action works in three ways: tap, click or key, gamepad button. The table "Controls" in `HANDOFF.md` lists them. `Hud.hint` shows the key only on the device that has it. Keep the lower corners free on a phone: thumbstick left, jump button right. A rule of thumb: buttons are at least 24 pixels high on the emulated phone screen, important ones 32 or more.

## Check it

1. Start a playtest and emulate a phone: `StudioDeviceSimulatorService:SetDeviceAsync("iphone_6_Plus")` in Edit.
2. Open the window and run `scripts/ui_fit.luau` from the skill `sim-testing` in the client. It names text that does not fit, buttons that are cut off, and buttons that are too small.
3. Take a screenshot and look at it. The script does not see ugly.
4. Test with full values: ten animals, the longest name, the largest number (`TestSave`).
5. End with `StopSimulationAsync()`.

For a different style use a general Roblox UI skill. Reference pictures of other games are for looking only and are never shipped.
