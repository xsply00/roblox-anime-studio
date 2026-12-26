"""Starts a new simulator from the code of a finished one with the same layout (src/shared/Products.luau, Economy.luau, tests, tools, art/blender).
Run: python new_game.py "<new folder>" "<Name>" --from "<finished game>" --port 34874 [--place <place id>]
Copies code, tests, tools and model scripts, clears what belongs to the old game (place, port, Robux items, group), and leaves the old
game untouched. Models and map are not files: build them in the new place with StudioTools/Install and BuildMap."""
import argparse, json, re, shutil, sys
from pathlib import Path

STUB = """# {name}: handoff

Started from the code of {old} with `sim-start/scripts/new_game.py`.

## Open it

1. `rojo serve default.project.json --port {port}`, then connect the Rojo plugin in the new place.
2. Turn `StreamingEnabled` off in the Workspace. In Edit run `Install`, `BuildMap` and `SetMood` (see the skill sim-map).
3. Press Play.

## Still from the old game

- [ ] `src/shared/Catalog.luau`: names, themes and opening days of the locations
- [ ] `tools/balance.py`: targets, then run it to write `Numbers.luau`
- [ ] `src/shared/Products.luau`: every Id is 0 until the item exists on the Creator Dashboard
- [ ] `src/shared/Economy.luau`: `Economy.Group` is 0 until there is a group
- [ ] `src/server/Admin.luau`: `ADMINS`
- [ ] models, sky, pictures and sounds (skills sim-models, sim-pets, sim-map, sim-juice)
- [ ] the core action itself: `Flight.luau`, `Objects.luau`, `Net.Throw`
"""

def main():
    a = argparse.ArgumentParser()
    a.add_argument("folder", type=Path); a.add_argument("name"); a.add_argument("--from", dest="old", type=Path, required=True)
    a.add_argument("--port", type=int, required=True); a.add_argument("--place", type=int)
    a = a.parse_args(); new, OLD = a.folder.resolve(), a.old.resolve()
    if new.exists() and any(new.iterdir()): sys.exit(f"{new} is not empty")
    if new == OLD or OLD in new.parents: sys.exit("choose a folder outside of the old game")
    for d in ("src", "tests", "tools"):
        shutil.copytree(OLD / d, new / d, ignore=shutil.ignore_patterns("__pycache__"))
    for d in ("art/blender/cache", "art/previews", "art/sfx", "Uploads", "design"): (new / d).mkdir(parents=True)
    for f in (OLD / "art/blender").glob("*.py"): shutil.copy2(f, new / "art/blender")
    for f in ("selene.toml", "stylua.toml", "art/ids.json", "art/sfx/spec.json"): shutil.copy2(OLD / f, new / f)

    p = json.loads((OLD / "default.project.json").read_text("utf8"))
    p["name"], p["servePort"] = re.sub(r"\W", "", a.name.title()), a.port
    if a.place: p["servePlaceIds"] = [a.place]
    else: p.pop("servePlaceIds", None)
    (new / "default.project.json").write_text(json.dumps(p, indent=2) + "\n", "utf8")

    def edit(file, pattern, to):
        f = new / file; text, n = re.subn(pattern, to, f.read_text("utf8"))
        if not n: sys.exit(f"{file}: nothing to change, look at it by hand: {pattern}")
        f.write_text(text, "utf8", newline="\n"); return n
    n = edit("src/shared/Products.luau", r"\bId = \d+,", "Id = 0,")
    edit("src/shared/Economy.luau", r"(?m)^Economy\.Group = \d+", "Economy.Group = 0")
    (new / "HANDOFF.md").write_text(STUB.format(name=a.name, port=a.port, old=OLD.name), "utf8")
    print(f"{new}: {sum(f.is_file() for f in new.rglob('*'))} files, port {a.port}, {n} Robux items set to 0. Next: HANDOFF.md")

if __name__ == "__main__": main()
