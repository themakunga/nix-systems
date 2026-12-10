# Application modules and platform bases

Application modules live in `modules/`. Hosts import entries from
`applicationModules`, `darwinModules` or `nixosModules` directly. Use
`mkAppModule` for apps that follow `my.apps.<name>.enable`. Composite modules
and services with an existing option schema keep that schema.

| Directory | Use |
| --- | --- |
| `agents/` | Coding agents, model runtimes and shared agent tools |
| `communication/` | Email, messaging and chat clients |
| `desktop/` | Graphical applications, terminal emulators and desktop utilities |
| `development/` | Cloud tooling, forge clients and developer utilities |
| `networking/` | VPNs, DNS, file sharing, proxies and tunnels |
| `services/` | Containers, hosted applications and video capture |
| `terminal/` | Shell, TUI applications and terminal utilities |

## Profiles

Reusable host and user profiles live in `Profiles/` and are exported as
`profileModules`. A host imports a role once and names the primary one with `my.primaryProfile`. The role file
defines the accounts, permissions and role settings. For example, `work`
provides Nicolas's work account and imports the GLaDOS service profile and
shared personal settings. `personal` provides Nicolas's personal account.
Linux hosts can select `nicolas`, `nicolas-server`, `mediaserver`, `pihole`
or `steamdeck` according to the machine's role. Hardware and per-host
configuration remain in the host and platform modules.

## Platform selection

- `base/darwin.nix` is the macOS base for Kanagawa and Outer Heaven.
- `base/nixos-x86.nix` is the x86_64 base for MSF, Motherbase and Steam Deck. The x86 bootstrap uses a smaller explicit module list.
- `base/raspberry-pi.nix` is the shared Raspberry Pi base. The Pi 5 bootstrap extends it with the Pi 5 SD image. The other Pi hosts select their board and boot modules separately.
- The Pi Zero 2 W and Pi 5 hardware modules are board-specific. Pi-hole, OpenTofu DNS, uStreamer and Remote Touchpad are currently selected by Pi hosts and use NixOS facilities. Their current placement on a Pi is not an architecture restriction.
- Point Reader is a Darwin application. WeChat selects different packages on Darwin and x86_64 Linux. Graphical applications such as Ghostty and Handy keep their existing platform-specific package selection.

Runtime support depends on the module's package and service definitions and the
target host. See [the module inventory](module-inventory.md) for the earlier
host import and enablement snapshot.

## Desktop packages

Use the Nix-managed Homebrew cask on Darwin when the desktop application has
one. Use a Homebrew formula for a suitable command-line distribution and a
Nix package on NixOS. Bruno, DBeaver and WezTerm declare their Darwin and
NixOS modules in the same file and share the same `my.apps.<name>.enable` flag.

| App | Darwin cask | NixOS package |
| --- | --- | --- |
| Bruno | `bruno` | `pkgs.bruno` |
| DBeaver | `dbeaver-community` | `pkgs.dbeaver-bin` |
| WezTerm | `wezterm` | `pkgs.wezterm` |

Run `make host-tree` after changing host modules, profiles or packages.
It refreshes the evaluated host and user inventory in the root README.
