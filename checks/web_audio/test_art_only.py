import os
import subprocess
import tempfile
import unittest
from pathlib import Path

from art_only import art_only


class ArtOnlyTest(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        cwd = os.getcwd()
        self.addCleanup(os.chdir, cwd)
        os.chdir(temp.name)
        subprocess.run(["git", "init", "-q"], check=True)
        self.base = self.commit({"assets/kit/coat.tres": '[gd_resource type="ShaderMaterial" format=3]\n'})

    def commit(self, files):
        for name, content in files.items():
            path = Path(name)
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(content)
        subprocess.run(["git", "add", "."], check=True)
        subprocess.run(["git", "-c", "user.name=Test", "-c", "user.email=test@example.com",
                        "commit", "-qm", "fixture"], check=True)
        return subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()

    def test_art_and_accompanying_checks(self):
        head = self.commit({"assets/kit/animal.glb": "model", "assets/kit/PROVENANCE.md": "note",
                            "assets/kit/animal.glb.import": "import", "checks/museum_village/test_view.gd": "check",
                            "checks/museum_village/test_view.gd.uid": "uid://test"})
        self.assertTrue(art_only(self.base, head))
        audio_test = self.commit({"checks/museum_village/test_spatial_sound.gd": "audio check"})
        self.assertFalse(art_only(self.base, audio_test))
        mixed = self.commit({"museum/core/sound.gd": "sound"})
        self.assertFalse(art_only(self.base, mixed))

    def test_material_type_on_both_sides(self):
        head = self.commit({"assets/kit/coat.tres": '[gd_resource type="StandardMaterial3D" format=3]\n'})
        self.assertTrue(art_only(self.base, head))
        audio = self.commit({"assets/kit/coat.tres": '[gd_resource type="AudioStreamWAV" format=3]\n'})
        self.assertFalse(art_only(head, audio))
        self.assertFalse(art_only(audio, head))

    def test_notes_alone_and_empty_ranges(self):
        head = self.commit({"assets/kit/PROVENANCE.md": "note"})
        self.assertFalse(art_only(self.base, head))
        self.assertFalse(art_only(head, head))
        self.assertFalse(art_only("", head))
