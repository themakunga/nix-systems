#!/usr/bin/env python3
"""Render the host, profile and package inventory in the root README."""

import argparse
import json
from pathlib import Path
import re
import subprocess
from textwrap import wrap

ROOT = Path(__file__).resolve().parents[2]
START = "<!-- host-tree:start -->"
END = "<!-- host-tree:end -->"
MODULE = re.compile(r"\bself\.((?:application|common|darwin|development|device|nixos|profile|rpi)Modules\.[\w.-]+)")


def package_lines(label, values, branch, continuation):
    text = ", ".join(values) or "None"
    return wrap(
        text,
        width=120,
        initial_indent=f"{branch}{label}: ",
        subsequent_indent=continuation,
        break_on_hyphens=False,
        break_long_words=False,
    )


def render(inventory, declarations):
    output = [
        "## Host tree",
        "",
        "Each host imports its platform and application modules directly. The packages below are evaluated from Nix.",
        "Homebrew casks and formulae appear in the host branch because nix-darwin installs them during system activation.",
        "",
    ]
    groups = [("Darwin", "aarch64-darwin"), ("NixOS", "aarch64-linux"), ("NixOS", "x86_64-linux")]
    for family, platform in groups:
        output.extend([f"### {family} · {platform}", ""])
        for name, host in sorted(inventory.items()):
            if (host["platform"], host["hostPlatform"]) != (family, platform):
                continue
            output.extend(["<details>", f"<summary><code>{name}</code> · {host['primary']}</summary>", "", "```text", name])
            output.extend(package_lines("Host modules", declarations.get(name, []), "├── ", "│   "))
            output.append("├── Host packages")
            for label in ("apps", "packages", "casks", "brews"):
                output.extend(package_lines(label.title(), host["system"][label], "│   ├── ", "│   │   "))
            output.append("└── Users")
            for username, user in sorted(host["users"].items()):
                output.append(f"    ├── {username}")
                for label in ("profiles", "apps", "packages"):
                    output.extend(package_lines(label.title(), user[label], "    │   ├── ", "    │   │   "))
            output.extend(["```", "", "</details>", ""])
    return "\n".join(output).rstrip()


def update_readme(readme, tree):
    section = f"{START}\n{tree}\n{END}"
    if START not in readme and END not in readme:
        return f"{readme.rstrip()}\n\n{section}\n"
    before, delimiter, rest = readme.partition(START)
    _, closing, after = rest.partition(END)
    if not delimiter or not closing or START in rest or END in before or END in after:
        raise ValueError("Invalid host-tree markers in README")
    return before + section + after


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Fail if the README tree is out of date.")
    args = parser.parse_args()
    inventory = json.loads(subprocess.check_output(
        ["nix", "eval", "--json", "--no-write-lock-file", ".#lib.hostInventory"],
        cwd=ROOT,
        text=True,
    ))
    declarations = {}
    for path in (ROOT / "hosts").glob("*/*.nix"):
        host = "aperture-bootstrap" if path.stem == "aperture-science-bootstrap" else path.stem
        source = "\n".join(line.split("#", 1)[0] for line in path.read_text().splitlines())
        declarations[host] = sorted(set(MODULE.findall(source)))
    path = ROOT / "README.md"
    current = path.read_text()
    rendered = update_readme(current, render(inventory, declarations))
    if args.check:
        if rendered != current:
            parser.exit(1, "README host inventory is out of date. Run make host-tree.\n")
    elif rendered != current:
        path.write_text(rendered)


if __name__ == "__main__":
    main()
