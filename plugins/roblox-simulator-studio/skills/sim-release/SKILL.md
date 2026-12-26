---
name: sim-release
description: Get a Roblox simulator safely live and keep it safe - scan for backdoors and foreign scripts, last checks before saving or publishing, what only the owner can click, checking which version is live, settings on the Creator Dashboard, icon, thumbnails and description, and what to do when something is wrong after publishing. Use it whenever the user says publish, release, launch, go live, "is it ready", version, virus, backdoor, strange script, infected plugin, thumbnail, icon, game page, or asks what is left to do before opening the game.
---

# Release

Game folder: your project. The file names below are the ones from Throw a Sword, the game these skills were made from. Use them as a layout, or map them to your own files. Keep a list "Before the game opens to everyone" in your `HANDOFF.md`.

## Before every save or publish: foreign code

Infected Studio plugins and free models put scripts into a place. A typical one runs `require(<number>)`, code of a stranger, and only on live servers, so no playtest ever shows it. Therefore:

1. Run `scripts/scan_scripts.luau` with `execute_luau` in Edit. It changes nothing.
2. "Runs by itself" may list only the scripts of the project: here `ServerScriptService.Server.Main` and `StarterPlayer.StarterPlayerScripts.Client.Main`.
3. Open every suspicious line and understand it. `require` with a number, `loadstring`, `getfenv` and web requests have no place in this kind of game.
4. When something is found: stop, tell the user, keep a copy of the text as evidence, remove it, then look for where it came from (plugins, free models). Without that step it is back at the next start of Studio.
5. If Rojo shows a change nobody made while connecting, look at it before accepting.

A clean scan does not prove that a place is clean. It finds the known patterns.

## The checklist

Code and place

- [ ] The five checks without Studio pass (`sim-testing`)
- [ ] One whole playtest: throw, find, place, sell, train, buy, leave, come back
- [ ] The console shows no red line that belongs to the game
- [ ] `scripts/scan_scripts.luau` is clean, `zfight.luau` from `sim-map` is clean
- [ ] `TestSave` is gone, the phone simulator is off
- [ ] Old saves were tested if anything about saving changed
- [ ] The place is saved

Creator Dashboard, only the owner can do these

- [ ] Phone, tablet, computer and console are switched on
- [ ] Studio access to API services is on, and one normal session was saved and loaded
- [ ] Maturity questionnaire is filled in, with paid random items if there is paid luck
- [ ] Every pass and product has a picture, a price and is for sale
- [ ] `Economy.Group` has the id of the group, or the sign stays hidden
- [ ] Icon, thumbnails, title, description

After publishing

- [ ] Real phone, real gamepad, two players on one server
- [ ] One real purchase
- [ ] Leave, wait for a minute, come back: everything is still there
- [ ] One event with two servers

## Publishing

The user clicks File > Publish to Roblox (Alt+P). Prepare everything and tell them that it is ready. Do not publish for them and do not change who can join.

Afterwards you can see the version: `open_cloud_invoke`, GET `/assets/v1/assets/<place id>/versions?maxPageSize=8`, scope `asset:read`. Write number, date and content into `HANDOFF.md`. Running servers keep the old version until they are empty or restarted on the Dashboard. Say this when the user does not see the change.

If the new version is broken, the user can go back to an older one in the version history of the place. Do not go back to versions from before the last clean scan.

## The page of the game

- The icon shows one thing: the character, the giant thing, the funny moment. Readable at the size of a fingernail. No text, or one word.
- The thumbnail shows the promise of the game in one look and is true. A misleading picture brings people who leave in ten seconds, and that hurts more than fewer clicks.
- The title is short and says the action. The description begins with what you do.
- Never use names, figures or pictures of other games.

## Is it ready?

Answer with what is proven, what is open, and who has to do it. Do not promise success. The honest signs are in the first week: how many stay longer than a minute, and how many come back the next day.
