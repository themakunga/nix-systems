import importlib.util
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

SCRIPT = Path(__file__).resolve().parents[1] / "scripts/render-host-tree.py"
spec = importlib.util.spec_from_file_location("host_tree", SCRIPT)
host_tree = importlib.util.module_from_spec(spec)
spec.loader.exec_module(host_tree)


class HostTreeTests(unittest.TestCase):
    def test_keeps_system_and_profile_packages_in_separate_branches(self):
        inventory = {
            "example": {
                "platform": "Darwin",
                "hostPlatform": "aarch64-darwin",
                "primary": "work",
                "system": {"apps": ["network-service"], "packages": ["daemon"], "casks": [], "brews": []},
                "users": {"someone": {"profiles": ["work"], "apps": ["editor"], "packages": ["vim"]}},
            },
        }
        tree = host_tree.render(inventory, {"example": ["darwinModules.workstation-base"]})
        self.assertIn("### Darwin · aarch64-darwin", tree)
        self.assertIn("Host modules\n│   └── darwinModules.workstation-base", tree)
        self.assertIn("│   ├── Packages\n│   │   └── daemon", tree)
        self.assertIn("    │   ├── Profiles\n    │   │   └── work", tree)
        self.assertIn("    │   ├── Packages\n    │   │   └── vim", tree)

    def test_lists_each_value_on_its_own_branch(self):
        self.assertEqual(host_tree.package_lines("Apps", ["one", "two"], "├── ", "│   "),
                         ["├── Apps", "│   ├── one", "│   └── two"])
        self.assertEqual(host_tree.package_lines("Apps", [], "├── ", "│   "),
                         ["├── Apps", "│   └── None"])

    def test_replaces_generated_section_and_keeps_surrounding_text(self):
        original = "# Project\n"
        first = host_tree.update_readme(original, "old")
        first += "\nOther documentation.\n"
        updated = host_tree.update_readme(first, "new")
        self.assertTrue(updated.startswith(original))
        self.assertIn("new\n" + host_tree.END, updated)
        self.assertTrue(updated.endswith("Other documentation.\n"))
        self.assertEqual(updated, host_tree.update_readme(updated, "new"))
        with self.assertRaises(ValueError):
            host_tree.update_readme(host_tree.START, "new")

    def test_command_writes_inventory_and_detects_stale_readme(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            readme = root / "README.md"
            readme.write_text("# Test repository\n")
            directory = root / "hosts/darwin"
            directory.mkdir(parents=True)
            (directory / "example.nix").write_text("self.darwinModules.workstation-base\n")
            host = {
                "platform": "Darwin", "hostPlatform": "aarch64-darwin", "primary": "work",
                "system": {"apps": [], "packages": [], "casks": [], "brews": []},
                "users": {},
            }
            with patch.object(host_tree, "ROOT", root), patch.object(
                host_tree.subprocess, "check_output", return_value=json.dumps({"example": host})
            ):
                with patch("sys.argv", [SCRIPT.name]):
                    host_tree.main()
                self.assertIn("darwinModules.workstation-base", readme.read_text())
                with patch("sys.argv", [SCRIPT.name, "--check"]):
                    host_tree.main()
                    readme.write_text("# Outdated\n")
                    with patch("sys.stderr"), self.assertRaises(SystemExit):
                        host_tree.main()


if __name__ == "__main__":
    unittest.main()
