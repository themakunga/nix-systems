# Module inventory

Source revision: `6eba78f`.

The flake exports 156 project modules across nine categories. 133 are imported by at least one of the 10 host configurations.

Host lists include direct imports, bundle members, and transitive project imports. A dash means no declared host imports that module. Imported modules can define options without enabling a feature. This inventory describes declared configuration. It does not verify deployed generations.

Bootstrap configurations are `aperture-bootstrap` and `linux-bootstrap`. `watcher` is not present in this revision.

## Hosts

| Host | Project modules imported | Applications enabled via `my.apps` |
| --- | ---: | --- |
| `aperture-bootstrap` | 7 | — |
| `aperture-science` | 40 | `bat`, `github-cli`, `glow`, `handy`, `neovim`, `newsboat`, `opencode`, `remote-touchpad`, `tailscale-core`, `terminal-zsh`, `ub-mode`, `wechat`, `wezterm`, `yazi`, `zoxide` |
| `black-mesa` | 29 | `bat`, `glow`, `newsboat`, `tailscale-core`, `yazi`, `zoxide` |
| `kanagawa` | 84 | `bat`, `beeptui`, `claude-code`, `cliamp`, `codex`, `cspell`, `gcloud`, `gemini-cli`, `ghostty`, `github-cli`, `glados-tts`, `glow`, `halloy`, `handy`, `irssi`, `llama`, `matcha`, `nchat`, `neovim`, `newsboat`, `nlm`, `obsidian`, `opencode`, `point-reader`, `qmk`, `tailscale-core`, `tailscale-gui`, `terminal-zsh`, `wechat`, `weechat`, `wezterm`, `yazi`, `zoxide` |
| `linux-bootstrap` | 3 | — |
| `motherbase` | 32 | `bat`, `docker-host`, `glow`, `neovim`, `newsboat`, `podman`, `samba-share`, `tailscale-core`, `umami`, `yazi`, `zoxide` |
| `msf` | 25 | `bat`, `glow`, `newsboat`, `tailscale-core`, `yazi`, `zoxide` |
| `outer-heaven` | 93 | `aws-cli`, `bat`, `beeptui`, `claude-code`, `cliamp`, `codex`, `cspell`, `gcloud`, `gemini-cli`, `ghostty`, `github-cli`, `gitlab-cli`, `glados-tts`, `glow`, `halloy`, `handy`, `irssi`, `jira`, `matcha`, `nchat`, `neovim`, `newsboat`, `obsidian`, `point-reader`, `qmk`, `tailscale-core`, `tailscale-gui`, `terminal-zsh`, `tuifeed`, `wechat`, `weechat`, `wezterm`, `yazi`, `zoxide` |
| `steamdeck` | 26 | `bat`, `glow`, `newsboat`, `tailscale-core`, `tailscale-gui`, `yazi`, `zoxide` |
| `valve` | 15 | `bat`, `glow`, `newsboat`, `yazi`, `zoxide` |

## Applications

Flake namespace: `applicationModules`.

| Module | Hosts importing it |
| --- | --- |
| `agent-workspace` | `aperture-science`, `kanagawa`, `outer-heaven` |
| `ai` | `aperture-science`, `kanagawa`, `outer-heaven` |
| `aws-cli` | — |
| `bat` | `aperture-science`, `black-mesa`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck`, `valve` |
| `beeptui` | `kanagawa`, `outer-heaven` |
| `caddy.main` | — |
| `caddy.node` | — |
| `cliamp` | `kanagawa`, `outer-heaven` |
| `cloudflare-tunnel` | — |
| `coding-agents` | — |
| `container-stack` | — |
| `cspell` | — |
| `docker-host` | `motherbase` |
| `ghostty` | `kanagawa`, `outer-heaven` |
| `github-cli` | `aperture-science`, `kanagawa`, `outer-heaven` |
| `gitlab-cli` | — |
| `glados-tts` | `kanagawa`, `outer-heaven` |
| `glow` | `aperture-science`, `kanagawa`, `outer-heaven` |
| `google-cloud.gcloud` | `kanagawa` |
| `halloy` | `kanagawa`, `outer-heaven` |
| `handy` | `aperture-science`, `kanagawa`, `outer-heaven` |
| `irssi` | — |
| `jira` | `outer-heaven` |
| `kvm` | `black-mesa` |
| `matcha` | `kanagawa`, `outer-heaven` |
| `nchat` | `kanagawa`, `outer-heaven` |
| `neovim` | `aperture-science`, `kanagawa`, `motherbase`, `outer-heaven` |
| `newsboat` | `aperture-science`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck` |
| `nlm` | `kanagawa` |
| `obsidian` | `kanagawa`, `outer-heaven` |
| `ollama` | `outer-heaven` |
| `openconnect` | `kanagawa`, `outer-heaven` |
| `pihole` | `black-mesa` |
| `podman` | `motherbase` |
| `point-reader` | `kanagawa`, `outer-heaven` |
| `qmk` | `kanagawa`, `outer-heaven` |
| `remote-touchpad` | `aperture-science` |
| `samba-share` | `motherbase` |
| `tailscale.core` | `aperture-science`, `black-mesa`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck` |
| `tailscale.gui` | `kanagawa`, `outer-heaven`, `steamdeck` |
| `terminal-zsh` | `aperture-science`, `kanagawa`, `outer-heaven` |
| `tofu-dns` | `black-mesa` |
| `traefik` | — |
| `tuifeed` | `outer-heaven` |
| `ub-mode` | `aperture-science` |
| `umami` | `motherbase` |
| `wechat` | — |
| `weechat` | `kanagawa`, `outer-heaven` |
| `wezterm` | `aperture-science`, `kanagawa`, `outer-heaven` |
| `yazi` | `aperture-science`, `black-mesa`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck`, `valve` |
| `zoxide` | `aperture-science`, `black-mesa`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck`, `valve` |

## Shared system modules

Flake namespace: `commonModules`.

| Module | Hosts importing it |
| --- | --- |
| `agent-wiki` | `aperture-science`, `black-mesa`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck`, `valve` |
| `apps` | `aperture-science`, `black-mesa`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck`, `valve` |
| `arch.darwin.intel` | — |
| `arch.darwin.silicon` | `kanagawa`, `outer-heaven` |
| `arch.nixos.rpi` | `aperture-bootstrap`, `aperture-science`, `black-mesa`, `valve` |
| `arch.nixos.x64` | `linux-bootstrap`, `motherbase`, `msf`, `steamdeck` |
| `authorized-keys` | `aperture-bootstrap`, `aperture-science`, `black-mesa`, `linux-bootstrap`, `motherbase`, `msf`, `steamdeck`, `valve` |
| `claude-hooks` | `aperture-science`, `black-mesa`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck`, `valve` |
| `cloud-profiles` | `aperture-science`, `kanagawa`, `outer-heaven` |
| `devenv` | `kanagawa`, `outer-heaven` |
| `dotfiles` | `aperture-science`, `black-mesa`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck`, `valve` |
| `git-identity` | `black-mesa`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck` |
| `home-gpg-profiles` | — |
| `home-secrets` | `kanagawa`, `outer-heaven` |
| `host-secrets` | `aperture-science`, `black-mesa`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck` |
| `network` | `aperture-bootstrap`, `aperture-science`, `black-mesa`, `kanagawa`, `linux-bootstrap`, `motherbase`, `msf`, `outer-heaven`, `steamdeck`, `valve` |
| `secret-dotfiles` | `outer-heaven` |
| `settings` | `aperture-science`, `black-mesa`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck`, `valve` |
| `shared-plain` | `aperture-science`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck` |
| `shared-secrets` | `outer-heaven` |
| `sops-gpg` | `black-mesa`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck` |
| `userProfiles` | `aperture-science`, `black-mesa`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck` |
| `wallpaper` | `aperture-science`, `kanagawa`, `outer-heaven` |
| `weather` | `aperture-science`, `kanagawa`, `outer-heaven` |
| `workspace-identity` | `kanagawa`, `outer-heaven` |

## macOS

Flake namespace: `darwinModules`.

| Module | Hosts importing it |
| --- | --- |
| `agent-wiki-sync` | `kanagawa`, `outer-heaven` |
| `dock` | `kanagawa`, `outer-heaven` |
| `extras` | `kanagawa`, `outer-heaven` |
| `finder` | `kanagawa`, `outer-heaven` |
| `homebrew` | `kanagawa`, `outer-heaven` |
| `homebrewPackages` | — |
| `janitor` | `kanagawa`, `outer-heaven` |
| `keyboard` | `kanagawa`, `outer-heaven` |
| `linux-builder` | `outer-heaven` |
| `locale` | `kanagawa`, `outer-heaven` |
| `mail` | `kanagawa`, `outer-heaven` |
| `primaryUser` | `kanagawa`, `outer-heaven` |
| `security` | `kanagawa`, `outer-heaven` |
| `tiling` | `kanagawa`, `outer-heaven` |

## Development toolchains

Flake namespace: `developmentModules`.

| Module | Hosts importing it |
| --- | --- |
| `argocd` | `kanagawa`, `outer-heaven` |
| `aws` | `kanagawa`, `outer-heaven` |
| `containers` | `kanagawa`, `outer-heaven` |
| `gcp` | `kanagawa`, `outer-heaven` |
| `golang` | `kanagawa`, `outer-heaven` |
| `groovy` | `kanagawa`, `outer-heaven` |
| `iac` | `kanagawa`, `outer-heaven` |
| `ios-terminal` | `kanagawa` |
| `java` | `kanagawa`, `outer-heaven` |
| `lua` | `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck` |
| `nodejs` | `kanagawa`, `outer-heaven` |
| `python` | `kanagawa`, `outer-heaven` |
| `ruby` | `kanagawa`, `outer-heaven` |
| `rust` | `kanagawa`, `outer-heaven` |
| `swift` | `kanagawa`, `outer-heaven` |

## Devices

Flake namespace: `deviceModules`.

| Module | Hosts importing it |
| --- | --- |
| `audio` | `kanagawa`, `outer-heaven` |
| `hyperx` | `kanagawa`, `outer-heaven` |
| `logitech` | `kanagawa`, `outer-heaven` |
| `sony` | `kanagawa`, `outer-heaven` |

## NixOS

Flake namespace: `nixosModules`.

| Module | Hosts importing it |
| --- | --- |
| `base-machine` | `aperture-science`, `black-mesa`, `motherbase`, `msf`, `steamdeck` |
| `boot-loader` | — |
| `common` | — |
| `disko-x86` | `motherbase` |
| `hyprland-desktop` | `aperture-science` |
| `keyboard` | `black-mesa`, `motherbase`, `msf`, `steamdeck` |
| `nix-anywhere` | `aperture-science`, `motherbase` |
| `static-ip` | — |
| `terminal-kiosk` | — |
| `wifi` | `aperture-bootstrap`, `aperture-science`, `black-mesa` |

## Profiles

Flake namespace: `profileModules`.

| Module | Hosts importing it |
| --- | --- |
| `aws-credentials` | `aperture-science`, `kanagawa`, `outer-heaven` |
| `bbook` | `kanagawa` |
| `company` | `kanagawa`, `outer-heaven` |
| `darwin-mac` | `kanagawa`, `outer-heaven` |
| `glados` | `outer-heaven` |
| `grainger` | `outer-heaven` |
| `latam` | `outer-heaven` |
| `mediaserver` | `msf` |
| `nicolas-admin` | — |
| `nicolas-server` | `motherbase` |
| `nixos-x64` | `motherbase`, `msf`, `steamdeck` |
| `outer-heaven-workspaces` | `outer-heaven` |
| `personal` | `kanagawa`, `outer-heaven` |
| `pihole` | `black-mesa` |
| `steamdeck` | `steamdeck` |
| `terminal-tools` | `aperture-science`, `black-mesa`, `kanagawa`, `motherbase`, `msf`, `outer-heaven`, `steamdeck`, `valve` |
| `thoughtworks` | `outer-heaven` |
| `work` | `outer-heaven` |
| `zeroclaw` | — |

## Raspberry Pi

Flake namespace: `rpiModules`.

| Module | Hosts importing it |
| --- | --- |
| `common` | `aperture-bootstrap`, `aperture-science`, `black-mesa`, `valve` |
| `disko-nvme` | `aperture-science` |
| `disko-sd` | — |
| `hardware-rpi-zero2w` | `black-mesa` |
| `hardware-rpi5` | `aperture-bootstrap`, `aperture-science`, `valve` |
| `performance` | `aperture-science`, `black-mesa` |
| `sd-image` | `black-mesa` |
| `sd-image-rpi5` | `aperture-bootstrap`, `valve` |

## User accounts

Flake namespace: `userModules`.

| Module | Hosts importing it |
| --- | --- |
| `deck` | `steamdeck` |
| `glados` | `outer-heaven` |
| `media` | `msf` |
| `nicolas` | `aperture-science` |
| `nicolas-admin` | — |
| `nicolas-pihole` | `black-mesa` |
| `nicolas-server` | `motherbase` |
| `personal` | `kanagawa` |
| `wheatley` | — |
| `work` | `outer-heaven` |

## Scope

The inventory covers the project module namespaces above. External Nix modules, overlays, packages, helper functions, and bundle definitions are outside the catalog. Bundle members are counted under their own module namespaces.
