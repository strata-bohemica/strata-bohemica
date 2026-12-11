"""Stage immutable on-demand GLBs alongside a museum web export."""
import hashlib
import json
from pathlib import Path
import shutil
import sys

project = Path(__file__).resolve().parents[1]
data = project / "museum/data"
catalogue = json.loads((data / "assets.json").read_text())
destination = Path(sys.argv[1]) / "detail"
destination.mkdir(parents=True, exist_ok=True)
kits = json.loads((data / "landscape/assemblies.json").read_text())
epochs = set(json.loads((data / "periods/index.json").read_text())["epochs"])
active_kits = (kit for kit in kits.values() if not kit["epochs"] or epochs.intersection(kit["epochs"]))
refs = {part["model"] for kit in active_kits for part in kit["near"]}
refs.update(card["model"] for card in json.loads((data / "exhibits/collection.json").read_text()))
for ref in sorted(refs):
    asset, name = ref.split("/")
    source = project / "assets" / catalogue[asset]["models"][name]["file"]
    preview = json.loads((data / "previews" / (asset + "_" + name + ".json")).read_text())
    digest = hashlib.sha256(source.read_bytes()).hexdigest()
    if digest != preview["sha256"]:
        raise ValueError(f"{ref} changed; rebuild its preview")
    shutil.copyfile(source, destination / (digest + ".glb"))
