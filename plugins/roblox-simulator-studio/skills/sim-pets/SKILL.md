---
name: sim-pets
description: Make animals and pets for a Roblox simulator - modelling, rigs, walk and celebrate animations, moving hats and tails, mutations (gold, diamond, rainbow, galaxy, toxic, lava) with their own cartoon models and auras, sizes from tiny to colossal, name tags, carrying a pet, placing it on the plot, and the index of finds. Use it whenever the user mentions pets, animals, creatures, brainrots, mutations, auras, rarity colours, pet names, an index or collection, holding or placing something, or says pets look stiff, small, wrong or boring.
---

# Animals

Game folder: your project. The file names below are the ones from Throw a Sword, the game these skills were made from. Use them as a layout, or map them to your own files. Read `sim-models` first: grid, conventions, preview, upload and install are the same.

| File | Job |
|---|---|
| `art/blender/animals.py`, `animals2.py`, `animals3.py` | 128 animals, marked `@animal` |
| `art/blender/motion.py` | The animation of each body type |
| `art/blender/mutate.py` | Six mutated models of every animal |
| `art/blender/build_animals.py`, `clips.py`, `build_mutants.py` | Export, animation data, mutants |
| `src/client/Animals.luau` | Shows and moves them |
| `src/client/Aura.luau` | What glows and flies around mutated ones |
| `src/client/Carry.luau` | The animal over the head, putting it down, picking it up |
| `src/client/UI/Index.luau` | The collection |

## A new animal

1. Pick the body type: quad, bird, fly, worm, seal, crab, octo, snake, hop, biped or swim. The type brings the bones and all four clips: Idle 2.4 s, Walk 0.7 s, Celebrate 1.1 s, Trick 1.3 s.
2. Copy the closest animal in `animals3.py`. `rig(name, type)` starts it, `part(m, bone, pivot, parent)` gives the grid of one bone. Helpers like `quad`, `bird` and `biped` build a whole body from a few numbers. `face`, `smile` and `ears` make the look.
3. Give it one loose thing. Bones named Spin, Roll, Bob, Swing and Whisk move by themselves (`ex(m, "Bob", ...)`): a hat, a key in the back, a tail, balloons. This is what makes an animal look alive while it stands.
4. Look at it: `python job.py look_animals.py <names>`. Large eyes, a large head, short legs. It has to be cute or funny at the size of a phone screen.
5. `python job.py build_animals.py <from> <to>`, upload, ids into `RIGGED` in `Install.luau`, `python manifest.py`, install with `()`.
6. Add `Name:type` to `ANIMALS` in `Catalog.luau`, always at the end of its location. The number is stored in saves.

Rank 1 is the simple animal of a location, the last rank its star. Players should see from far away that it is rare.

## How they move

There is no Animator. `clips.py` bakes the clips to 20 pictures a second, and one loop in `Animals.luau` poses all animals. That way many animals cost little. Animals more than 170 studs away stand still, 90 with low effects. Use `Animals.new`, `Animals.move`, `Animals.play` and `Animals.remove`, and never build one by hand.

Size: income uses the real size, the picture uses `Economy.look` (size to the power 0.65), so a COLOSSAL is huge without covering the plot. The settings can show the animals of others smaller or not at all.

## Mutations

A colour filter was not enough. Every mutation is its own cartoon model and has something that moves:

- `mutate.py` repaints the cells in five tones (`THEME`) and adds shapes: a crown, crystals, flames, slime, clouds, a ring.
- `python build_mutants.py 2,3,4,5,6,7` needs no Blender. The numbers are gold, diamond, rainbow, galaxy, toxic, lava. It writes about 60 files. Ids go into `MUTANTS` in `Install.luau`, install one set with `("Mut7")`.
- `python job.py look_mutants.py Cat,Pig` shows them.
- `Aura.luau` adds the motion: pulsing colour, flashes, coins, planets, bubbles, embers.
- When the shape of a normal animal changes, its six mutants have to be built again.

A new mutation needs: an entry at the end of `Economy.Mutations`, a colour in `Catalog.MutationColors`, a `THEME`, an aura, an install set, and a run of the economy test.

## Names

The label shows income, then the name. The name has the colour of the mutation, or of the rarity when there is none (`Catalog.rarity`, `Catalog.fullName`: "GOLD BIG PIG").

Two facts about labels in the world: `AlwaysOnTop` did not draw at all over the plots, and `DistanceLowerLimit` does nothing when the size is in studs. `fit` in `Plots.luau` shrinks close labels.

## Carrying and placing

The animal is carried over the head at its real size, and `Cam.Lift` raises the camera for a large one. A tap on the own plot puts it down, a tap on an own animal takes it back, the bar at the bottom can be dragged. Animals keep out of the dummy and the walls through `Layout.free` and `Layout.roam`.

## Index

Every animal is a black shape until it is found. Rewards are claimed by hand, and the button shows how many wait (`Economy.waiting`, `Net.Claim`). Rewards are measured in income time, so they stay worth it.
