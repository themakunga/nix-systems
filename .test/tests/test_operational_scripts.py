import os
from pathlib import Path
import subprocess
import tempfile
import unittest

SCRIPTS = Path(__file__).resolve().parents[1] / "scripts"


class OperationalScriptTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.work = Path(temporary.name).resolve()
        self.log = self.work / "calls"
        self.env = dict(os.environ, PATH=f"{self.work}:{os.defpath}", CALLS=str(self.log))

    def mock(self, command, body):
        script = self.work / command
        script.write_text("#!/bin/sh\nset -eu\n" + body + "\n")
        script.chmod(0o755)

    def run_script(self, name, *args, answer=""):
        return subprocess.run(
            [str(SCRIPTS / name), *args],
            cwd=self.work,
            env=self.env,
            input=answer,
            text=True,
            capture_output=True,
            timeout=10,
        )

    def test_audio_scripts_select_both_devices_and_abort_before_switching(self):
        presets = {
            "audio-back": ("MacBook Pro Speakers", "MacBook Pro Microphone"),
            "audio-desktop": ("head radio", "HyperX QuadCast"),
            "audio-remote": ("head radio", "head radio"),
        }
        self.mock("SwitchAudioSource", '''
case "$1" in
    -a)
        case "$3" in
            output) printf '%s\\n' "$OUTPUT";;
            input) printf '%s\\n' "$INPUT";;
        esac;;
    -t) printf '%s|%s\\n' "$2" "$4" >> "$CALLS";;
    *) exit 99;;
esac
''')
        for script, (output, capture) in presets.items():
            with self.subTest(script=script):
                self.env.update(OUTPUT=output, INPUT=capture)
                result = self.run_script(script)
                self.assertEqual(result.returncode, 0, result.stderr)
                self.assertEqual(self.log.read_text().splitlines(), [f"output|{output}", f"input|{capture}"])
                self.log.unlink()
                self.env["INPUT"] = "Unavailable device"
                result = self.run_script(script)
                self.assertEqual(result.returncode, 1)
                self.assertIn("input device not found", result.stderr)
                self.assertFalse(self.log.exists())

    def mock_deploy_commands(self):
        self.mock("git", '''
case "$1" in
    rev-parse) pwd;;
    add) printf '%s\\n' "git $*" >> "$CALLS";;
    *) exit 99;;
esac
''')
        self.mock("nix", 'printf "%s\\n" "nix $*" >> "$CALLS"')

    def test_raspberry_pi_deploy_uses_existing_template_and_skips_kexec(self):
        self.mock_deploy_commands()
        self.mock("ssh", 'printf "%s\\n" "unexpected ssh" >> "$CALLS"; exit 99')
        template = self.work / "assets/templates/hardware-configuration.nix"
        template.parent.mkdir(parents=True)
        template.write_text("{}\n")
        result = self.run_script("deploy.sh", "192.0.2.10", ".#valve")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(self.log.read_text().splitlines(), [
            f"git add {template}",
            "nix run github:nix-community/nixos-anywhere -- --phases disko,install,reboot "
            "--copy-host-keys --flake .#valve root@192.0.2.10",
        ])

    def test_x86_deploy_updates_nixos_and_rejects_arm(self):
        self.mock_deploy_commands()
        self.mock("ssh", '''
case "$*" in
    *' exit') exit 0;;
    *) printf 'nixos\\t%s\\tyes\\tNixOS' "$ARCH";;
esac
''')
        self.env["ARCH"] = "x86_64"
        result = self.run_script("deploy-linux.sh", "msf", "192.0.2.10")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(self.log.read_text().splitlines(), [
            "git add -A",
            "nix run nixpkgs#nixos-rebuild -- switch --flake .#msf "
            "--target-host root@192.0.2.10 --build-host root@192.0.2.10",
        ])
        self.log.unlink()
        self.env["ARCH"] = "aarch64"
        result = self.run_script("deploy-linux.sh", "msf", "192.0.2.10")
        self.assertEqual(result.returncode, 1)
        self.assertFalse(self.log.exists())


if __name__ == "__main__":
    unittest.main()
