#!/usr/bin/env python3
"""Exercise the real Make targets with stub commands; never switches a system."""

import os
from pathlib import Path
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]

with tempfile.TemporaryDirectory(prefix="motherbase-switch-") as temporary:
    directory = Path(temporary)
    log = directory / "nix-arguments"
    home = directory / "home"
    vault = home / ".vaults" / "amgmt"
    vault.mkdir(parents=True)
    upstream = directory / "upstream.git"
    peer = directory / "peer"
    git_binary = shutil.which("git")
    for name, script in {
        "nix": '''#!/bin/sh
set -eu
local_commit=$("$SWITCH_TEST_GIT" -C "$HOME/.vaults/amgmt" rev-parse HEAD)
remote_commit=$("$SWITCH_TEST_GIT" --git-dir="$SWITCH_TEST_REMOTE" rev-parse main)
test "$local_commit" = "$remote_commit"
printf '%s\\n' "$@" > "$SWITCH_TEST_LOG"
''',
        "git": '''#!/bin/sh
test "$PWD" = "$HOME/.vaults/amgmt" || { echo "Unexpected git mutation" >&2; exit 91; }
exec "$SWITCH_TEST_GIT" "$@"
''',
        "sudo": '#!/bin/sh\necho "Unexpected local sudo" >&2\nexit 92\n',
    }.items():
        command = directory / name
        command.write_text(script)
        command.chmod(0o755)
    environment = {
        **os.environ,
        "HOME": str(home),
        "GIT_CONFIG_GLOBAL": os.devnull,
        "GIT_CONFIG_NOSYSTEM": "1",
        "GIT_AUTHOR_NAME": "Test",
        "GIT_AUTHOR_EMAIL": "test@example.test",
        "GIT_COMMITTER_NAME": "Test",
        "GIT_COMMITTER_EMAIL": "test@example.test",
        "PATH": str(directory) + os.pathsep + os.environ["PATH"],
        "SWITCH_TEST_GIT": git_binary,
        "SWITCH_TEST_LOG": str(log),
        "SWITCH_TEST_REMOTE": str(upstream),
    }

    def git(path, *args):
        return subprocess.check_output(
            [git_binary, "-C", str(path), *map(str, args)], env=environment, text=True,
        ).rstrip("\n")

    def make(*args):
        return subprocess.run(
            ["make", f"HOME={home}", *args], cwd=ROOT, env=environment,
            text=True, capture_output=True, timeout=30,
        )

    git(directory, "init", "--bare", "-b", "main", upstream)
    git(vault, "init", "-b", "main")
    (vault / "shared.txt").write_text("base\n")
    (vault / ".gitignore").write_text("ignored.txt\n")
    git(vault, "add", "-A")
    git(vault, "commit", "-m", "Seed amgmt")
    git(vault, "remote", "add", "origin", upstream)
    git(vault, "push", "origin", "main")
    git(directory, "clone", upstream, peer)
    (peer / "remote.txt").write_text("remote\n")
    git(peer, "add", "remote.txt")
    git(peer, "commit", "-m", "Update upstream")
    git(peer, "push", "origin", "main")
    (vault / "shared.txt").write_text("local\n")
    (vault / "new.txt").write_text("new\n")
    (vault / "ignored.txt").write_text("ignored\n")
    assert make().returncode == 0
    assert git(vault, "status", "--porcelain") == " M shared.txt\n?? new.txt"

    cases = [
        ("switch-motherbase", [], "motherbase.local", "root@motherbase.local"),
        ("switch-motherbase", ["TARGET_IP=motherbase.local"], "motherbase.local", "root@motherbase.local"),
        ("switch-motherbase", ["TARGET_IP=192.0.2.10"], "192.0.2.10", "root@192.0.2.10"),
        ("switch-motherbase", ["TARGET_IP=192.168.1.100"], "192.168.1.100", "root@192.168.1.100"),
        ("deploy-motherbase", [], "motherbase.local", "root@motherbase.local"),
        ("switch-motherbase", ["TARGET_IP=192.0.2.10", "BUILD_HOST=builder@example.test"], "192.0.2.10", "builder@example.test"),
        ("deploy-motherbase", ["TARGET_IP=192.0.2.11"], "192.0.2.11", "root@192.0.2.11"),
    ]
    for target, hostname in [("switch-msf", "msf"), ("switch-aperture", "aperture-science")]:
        cases.extend([
            (target, [], hostname + ".local", "root@" + hostname + ".local"),
            (target, ["TARGET_IP=" + hostname + ".local"], hostname + ".local", "root@" + hostname + ".local"),
            (target, ["TARGET_IP=192.0.2.10"], "192.0.2.10", "root@192.0.2.10"),
            (target, ["TARGET_IP=192.168.1.100"], "192.168.1.100", "root@192.168.1.100"),
            (target, ["TARGET_IP=192.0.2.10", "BUILD_HOST=builder@example.test"], "192.0.2.10", "builder@example.test"),
        ])
    cases.extend([
        ("switch-aperture", ["APERTURE_IP=192.0.2.20"], "192.0.2.20", "root@192.0.2.20"),
        ("switch-aperture", ["APERTURE_IP=192.0.2.20", "TARGET_IP=192.0.2.21"], "192.0.2.21", "root@192.0.2.21"),
    ])
    for target, overrides, address, builder in cases:
        log.unlink(missing_ok=True)
        result = make(target, *overrides)
        assert result.returncode == 0, result.stdout + result.stderr
        hostname = {"switch-msf": "msf", "switch-aperture": "aperture-science"}.get(target, "motherbase")
        assert log.read_text().splitlines() == [
            "run", "nixpkgs#nixos-rebuild", "--", "switch", "--flake", ".#" + hostname,
            "--target-host", "root@" + address, "--build-host", builder,
            *(["--use-substitutes"] if target == "switch-aperture" else []), "--no-reexec",
        ]
    assert git(vault, "show", "HEAD:shared.txt") == "local"
    assert git(vault, "show", "HEAD:new.txt") == "new"
    assert git(vault, "show", "HEAD:remote.txt") == "remote"
    assert git(vault, "ls-files", "ignored.txt") == ""
    assert git(vault, "rev-list", "--count", "HEAD") == "4"

    git(peer, "pull", "--ff-only", "origin", "main")
    (peer / "shared.txt").write_text("remote conflict\n")
    git(peer, "commit", "-am", "Update the shared file upstream")
    git(peer, "push", "origin", "main")
    (vault / "shared.txt").write_text("local conflict\n")
    log.unlink()
    conflict = make("switch-motherbase")
    assert conflict.returncode != 0 and "CONFLICT" in conflict.stdout
    assert not log.exists()
    assert git(vault, "show", "HEAD:shared.txt") == "local conflict"
    assert git(upstream, "show", "main:shared.txt") == "remote conflict"
    (vault / "shared.txt").write_text("resolved\n")
    git(vault, "add", "shared.txt")
    git(vault, "commit", "-m", "Resolve shared file conflict")
    assert make("switch-motherbase").returncode == 0

    reject_push = upstream / "hooks" / "pre-receive"
    reject_push.write_text("#!/bin/sh\nexit 1\n")
    reject_push.chmod(0o755)
    (vault / "shared.txt").write_text("retry push\n")
    log.unlink()
    assert make("switch-motherbase").returncode != 0
    assert not log.exists()
    saved = git(vault, "rev-parse", "HEAD")
    assert git(vault, "show", "HEAD:shared.txt") == "retry push"
    reject_push.unlink()
    assert make("switch-motherbase").returncode == 0
    assert git(upstream, "rev-parse", "main") == saved

    (directory / "nix").write_text("#!/bin/sh\nexit 42\n")
    for target in ["switch-motherbase", "switch-msf", "switch-aperture"]:
        failed = make(target)
        assert failed.returncode != 0, "A failed rebuild must fail Make"

print("Remote switch checks passed: command routing, amgmt synchronization and conflict recovery.")
