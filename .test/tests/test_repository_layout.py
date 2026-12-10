from pathlib import Path
import re
import unittest

ROOT = Path(__file__).resolve().parents[2]


class RepositoryLayoutTests(unittest.TestCase):
    def test_required_root_files_and_directories(self):
        for directory in ("assets", "docs", "hosts", "lib", "modules", "packages", "Profiles", ".test"):
            self.assertTrue((ROOT / directory).is_dir(), directory)
        for path in ("default.nix", "develop.nix", "devenv.nix", "shell.nix", "README.md", ".pre-commit-config.yaml"):
            self.assertTrue((ROOT / path).is_file(), path)
        for retired in ("MODULES.md", ".old"):
            self.assertFalse((ROOT / retired).exists(), retired)

    def test_workflows_use_existing_repository_scripts(self):
        workflows = sorted((ROOT / ".github/workflows").glob("*.yaml"))
        self.assertTrue(workflows)
        for workflow in workflows:
            with self.subTest(workflow=workflow.name):
                text = workflow.read_text()
                for script in re.findall(r"(?<![\w.])\.test/scripts/[^\s'\")]+", text):
                    self.assertTrue((ROOT / script).is_file(), script)

    def test_operational_scripts_have_documented_tests(self):
        test_docs = (ROOT / ".test/README.md").read_text()
        scripts = (ROOT / ".test/scripts").iterdir()
        for script in scripts:
            if script.is_file():
                self.assertIn(f"`{script.name}`", test_docs)


if __name__ == "__main__":
    unittest.main()
