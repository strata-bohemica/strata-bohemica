"""Decide whether a Pages build can omit the real-time Chromium audio checks."""
import re
import subprocess
import sys
from pathlib import PurePosixPath


def git(*args):
    return subprocess.check_output(["git", *args])


def art_only(base, head):
    if not base or not head:
        return False

    # Without rename detection, both sides of a rename must qualify independently.
    changes = iter(git("diff", "--no-renames", "--name-status", "-z", base, head).split(b"\0"))
    found_art = False
    for status in changes:
        if not status:
            break
        path = PurePosixPath(next(changes).decode("utf-8", "surrogateescape"))
        if path.parts[0] == "assets" and path.name == "PROVENANCE.md":
            continue
        test_path = path.with_suffix("") if path.suffix == ".uid" else path
        if test_path.as_posix() in {
            "checks/museum_village/test_shared_landscape.gd",
            "checks/museum_village/test_view.gd",
            "checks/museum_village/test_mini_house_repairs.gd",
        }:
            continue

        asset = path.parts[0] == "assets"
        if asset and path.suffix == ".import":
            path = path.with_suffix("")
        if asset and path.suffix in {".glb", ".gltf", ".png", ".jpg", ".jpeg", ".webp"}:
            found_art = True
        elif path.parts[0] in {"assets", "museum"} and path.suffix == ".gdshader":
            found_art = True
        elif path.parts[0] in {"assets", "museum"} and path.suffix == ".tres":
            revisions = [rev for rev, absent in [(base, b"A"), (head, b"D")] if status != absent]
            for rev in revisions:
                contents = git("show", f"{rev}:{path}")
                if not re.match(rb'^\[gd_resource type="(?:StandardMaterial3D|ORMMaterial3D|ShaderMaterial)"[ \]]', contents):
                    return False
            found_art = True
        else:
            return False
    return found_art


if __name__ == "__main__":
    try:
        skip = art_only(*sys.argv[1:])
    except subprocess.CalledProcessError:
        # A missing comparison commit (e.g. a force push) still gets audio coverage.
        skip = False
    print("true" if skip else "false")
