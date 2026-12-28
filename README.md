# Nix Systems Infrastructure

![NixOS](https://img.shields.io/badge/NixOS-5277C3?style=for-the-badge&logo=NixOS&logoColor=white)
![nix-darwin](https://img.shields.io/badge/nix--darwin-314A68?style=for-the-badge&logo=NixOS&logoColor=white)
![Latest Release](https://img.shields.io/github/v/release/themakunga/nix-systems?style=for-the-badge&color=success)

[English](#english) | [Español](#español)

## English

Declarative infrastructure for personal workstations, homelab servers and ARM
devices, using NixOS, nix-darwin, flakes and SOPS.

### Hosts

| Platform              | Hosts                                                                                 |
| --------------------- | ------------------------------------------------------------------------------------- |
| macOS / Apple Silicon | `kanagawa` (primary workstation) |
| macOS / Apple Silicon | `outer-heaven` (secondary Mac) |
| NixOS / x86_64 | `msf` (server/workstation) |
| NixOS / x86_64 | `motherbase` (home server) |
| NixOS / x86_64 | `steamdeck` (handheld) |
| NixOS / aarch64 | `aperture-science` (ARM node) |
| NixOS / aarch64 | `black-mesa` (PiKVM/uStreamer) |
| NixOS / aarch64 | `valve` (utility node) |

`lsp-dummy` is an internal configuration for language-server caching.

### Documentation

| Topic                                         | Guide                                             |
| --------------------------------------------- | ------------------------------------------------- |
| Installation, remote deployment and SD images | [Installation](docs/installation.md)              |
| macOS activation, MAS, audio and Podman       | [Darwin](docs/darwin.md)                          |
| Point Reader, VoiceOver and speech to text    | [Accessibility](docs/accessibility.md)            |
| Application options and Umami                 | [Applications and services](docs/applications.md) |
| Shared vault, hooks and synchronization       | [AI agents](docs/agents.md)                       |
| Branches, versioning and release publication  | [Releases](docs/releases.md)                      |
| Development shell, CI and validation          | [Development](docs/development.md)                |
| Point Reader implementation and checks        | [Point Reader](docs/point-reader.md)              |
| iPad keyboard and touchpad                    | [iPad control](docs/ipad-touchpad.md)             |

### Quick start

```sh
nix develop
pre-commit run --all-files
```

See the [installation guide](docs/installation.md) before applying a host
configuration. Download bootstrap installers from the
[latest release](https://github.com/themakunga/nix-systems/releases/latest).
`develop` is the integration branch; stable releases build the owner-approved
`main`.

## Español

Infraestructura declarativa para estaciones de trabajo, servidores domésticos y
nodos ARM con NixOS, nix-darwin, flakes y SOPS. Los hosts aparecen en la tabla
anterior.

### Documentación

| Tema                                         | Guía                                                     |
| -------------------------------------------- | -------------------------------------------------------- |
| Instalación, despliegue remoto e imágenes SD | [Instalación](docs/installation.md#español)              |
| Activación de macOS, MAS, audio y Podman     | [Darwin](docs/darwin.md#español)                         |
| Point Reader, VoiceOver y dictado STT        | [Accesibilidad](docs/accessibility.md#español)           |
| Opciones de aplicaciones y Umami             | [Aplicaciones y servicios](docs/applications.md#español) |
| Vault compartido, hooks y sincronización     | [Agentes de IA](docs/agents.md#español)                  |
| Ramas, versiones y publicación               | [Releases](docs/releases.md#español)                     |
| Entorno de desarrollo, CI y comprobaciones   | [Desarrollo](docs/development.md#español)                |
| Teclado y touchpad desde un iPad             | [Control desde iPad](docs/ipad-touchpad.md)              |

### Inicio rápido

```sh
nix develop
pre-commit run --all-files
```

Consulta [Instalación](docs/installation.md#español) antes de aplicar la
configuración. Los instaladores iniciales están en el
[último release](https://github.com/themakunga/nix-systems/releases/latest).
`develop` integra los cambios; los releases estables se construyen desde `main`,
aprobada por el propietario.

## Repository reference

| Path | Purpose |
| --- | --- |
| [modules/](modules/) | Applications grouped by function and platform bases |
| [hosts/](hosts/) | NixOS and macOS host configurations |
| [lib/](lib/) | Shared Nix helpers |
| [packages/](packages/) | Package definitions |
| [assets/](assets/) | Wallpapers, sounds and other assets |
| [docs/](docs/) | Guides and module inventory |
| [Profiles/](Profiles/) | Host and user profiles |
| [.test/](.test/) | Operational scripts and their tests |
| [.github/workflows/](.github/workflows/) | GitHub Actions workflows |
| [default.nix](default.nix) | Unstable package overlay and flake package settings |
| [develop.nix](develop.nix) | Shared development tool list for Nix and devenv |
| [Makefile](Makefile) | Build and validation targets |

The default branch is `develop`. Use the tracked manifests and scripts above
when preparing changes; keep local credentials and generated files out of
commits.

<!-- host-tree:start -->
## Host tree

Each host imports its platform and application modules directly. The packages below are evaluated from Nix.
Homebrew casks and formulae appear in the host branch because nix-darwin installs them during system activation.

### Darwin · aarch64-darwin

<details>
<summary><code>kanagawa</code> · personal</summary>

```text
kanagawa
├── Host modules
│   ├── applicationModules.artcraft
│   ├── applicationModules.cliamp
│   ├── applicationModules.colab-cli
│   ├── applicationModules.matcha
│   ├── applicationModules.nlm
│   ├── applicationModules.obs
│   ├── darwinModules.tiling
│   ├── darwinModules.workstation-base
│   ├── developmentModules.ios-terminal
│   ├── profileModules.aws-credentials
│   ├── profileModules.bbook
│   ├── profileModules.company
│   └── profileModules.personal
├── Host packages
│   ├── Apps
│   │   ├── beeptui
│   │   ├── claude-code
│   │   ├── cliamp
│   │   ├── codex
│   │   ├── colab-cli
│   │   ├── gcloud
│   │   ├── gemini-cli
│   │   ├── ghostty
│   │   ├── github-cli
│   │   ├── glados-tts
│   │   ├── halloy
│   │   ├── handy
│   │   ├── llama
│   │   ├── matcha
│   │   ├── nchat
│   │   ├── neovim
│   │   ├── nlm
│   │   ├── obsidian
│   │   ├── opencode
│   │   ├── point-reader
│   │   ├── qmk
│   │   ├── tailscale-core
│   │   ├── tailscale-gui
│   │   ├── terminal-zsh
│   │   ├── weechat
│   │   └── wezterm
│   ├── Packages
│   │   ├── SonyBridge
│   │   ├── actionlint
│   │   ├── aerospace
│   │   ├── agnix-lsp
│   │   ├── ai
│   │   ├── ai-embed
│   │   ├── ai-image
│   │   ├── ai-model
│   │   ├── ai-route
│   │   ├── ai-server
│   │   ├── ai-speak
│   │   ├── ai-transcribe
│   │   ├── ai-vision
│   │   ├── alejandra
│   │   ├── argocd
│   │   ├── argocd-autopilot
│   │   ├── audio-back
│   │   ├── audio-desktop
│   │   ├── audio-remote
│   │   ├── avr-gcc-wrapper
│   │   ├── avrdude
│   │   ├── awscli2
│   │   ├── bash-interactive
│   │   ├── beeptui
│   │   ├── black
│   │   ├── brew
│   │   ├── bun
│   │   ├── bundler
│   │   ├── cachix
│   │   ├── cargo
│   │   ├── cargo-audit
│   │   ├── cargo-watch
│   │   ├── cfn-lint
│   │   ├── checkstyle
│   │   ├── claude-code
│   │   ├── cliamp
│   │   ├── clippy
│   │   ├── cocoapods
│   │   ├── codex
│   │   ├── cspell-language-server
│   │   ├── curl
│   │   ├── darwin-help
│   │   ├── darwin-manpages
│   │   ├── darwin-manual-html
│   │   ├── darwin-option
│   │   ├── darwin-rebuild
│   │   ├── darwin-uninstaller
│   │   ├── darwin-version
│   │   ├── delve
│   │   ├── deno
│   │   ├── devenv
│   │   ├── dfu-util
│   │   ├── docker
│   │   ├── docker-compose
│   │   ├── docker-credential-helpers
│   │   ├── duf
│   │   ├── efm-langserver
│   │   ├── eslint
│   │   ├── fastfetch
│   │   ├── fastlane
│   │   ├── fd
│   │   ├── ffmpeg
│   │   ├── fzf
│   │   ├── gama-tui
│   │   ├── gawk
│   │   ├── gcc-arm-embedded
│   │   ├── gcc-wrapper
│   │   ├── gdu
│   │   ├── gemini-cli
│   │   ├── gh
│   │   ├── gh-dash
│   │   ├── ghostscript
│   │   ├── git
│   │   ├── gitlab-ci-ls
│   │   ├── glados-agent
│   │   ├── glados-say
│   │   ├── gnumake
│   │   ├── gnupg
│   │   ├── go
│   │   ├── go-task
│   │   ├── golangci-lint
│   │   ├── google-cloud-sdk-565.0.0
│   │   ├── google-java-format
│   │   ├── gopls
│   │   ├── gotools
│   │   ├── gradle
│   │   ├── groovy
│   │   ├── groovy-language-server
│   │   ├── imagemagick
│   │   ├── ios-deploy
│   │   ├── ios-sim
│   │   ├── janitor
│   │   ├── jdt-language-server
│   │   ├── jq
│   │   ├── k9s
│   │   ├── kubectl
│   │   ├── kubectx
│   │   ├── kubernetes-helm
│   │   ├── kustomize
│   │   ├── lazydocker
│   │   ├── lazygit
│   │   ├── lazysql
│   │   ├── llama-cpp
│   │   ├── lua
│   │   ├── lua-language-server
│   │   ├── markitdown
│   │   ├── matcha
│   │   ├── maven
│   │   ├── mermaid-cli
│   │   ├── mpv-with-scripts
│   │   ├── nchat
│   │   ├── neovim
│   │   ├── nix
│   │   ├── nix-info
│   │   ├── nix-zsh-completions
│   │   ├── nixd
│   │   ├── nlm
│   │   ├── nodejs
│   │   ├── npm-check-updates
│   │   ├── oh-my-posh
│   │   ├── opencode
│   │   ├── opentofu
│   │   ├── pandoc-cli
│   │   ├── pinentry
│   │   ├── piper-tts
│   │   ├── pngpaste
│   │   ├── pnpm
│   │   ├── podman
│   │   ├── podman-compose
│   │   ├── poetry
│   │   ├── point-reader
│   │   ├── pre-commit
│   │   ├── prettier
│   │   ├── pulumi
│   │   ├── pyright
│   │   ├── python3
│   │   ├── python3-3.13.18-env
│   │   ├── qmk
│   │   ├── rclone
│   │   ├── ripgrep
│   │   ├── rubocop
│   │   ├── ruby
│   │   ├── ruby-lsp
│   │   ├── ruff
│   │   ├── rust-analyzer
│   │   ├── rustc
│   │   ├── rustfmt
│   │   ├── sops
│   │   ├── ssm-session-manager-plugin
│   │   ├── stow
│   │   ├── stylua
│   │   ├── swiftformat
│   │   ├── swiftlint
│   │   ├── switchaudio-osx
│   │   ├── tailscale
│   │   ├── taplo
│   │   ├── tdf
│   │   ├── terraform-ls
│   │   ├── texinfo-interactive
│   │   ├── texlive-2025-r78234-final-env
│   │   ├── tflint
│   │   ├── tfsec
│   │   ├── thefuck
│   │   ├── tmux
│   │   ├── tree-sitter
│   │   ├── tuist
│   │   ├── typescript
│   │   ├── typescript-language-server
│   │   ├── unzip
│   │   ├── uv
│   │   ├── vscode-langservers-extracted
│   │   ├── weather
│   │   ├── weechat-bin-env
│   │   ├── wget
│   │   ├── wthrr
│   │   ├── xcbeautify
│   │   ├── xcodegen
│   │   ├── xcodes
│   │   ├── yaml-language-server
│   │   ├── yamllint
│   │   ├── yq-go
│   │   ├── zsh
│   │   ├── zstd
│   │   └── zulu-ca-jdk
│   ├── Casks
│   │   ├── beeper
│   │   ├── chatgpt
│   │   ├── claude
│   │   ├── eqmac
│   │   ├── ferdium
│   │   ├── firefox
│   │   ├── firefox@developer-edition
│   │   ├── ghostty
│   │   ├── halloy
│   │   ├── handy
│   │   ├── iterm2
│   │   ├── lightcraft
│   │   ├── obs
│   │   ├── obsidian
│   │   ├── okta-verify
│   │   ├── openlens
│   │   ├── openlogi
│   │   ├── photocraft
│   │   ├── reminders-menubar
│   │   ├── soundcraft
│   │   ├── tailscale-app
│   │   ├── typora
│   │   ├── wezterm
│   │   └── zen
│   ├── Brews
│   │   ├── espeak-ng
│   │   ├── google-colab-cli
│   │   ├── mas
│   │   └── xcode-build-server
└── Users
    ├── nicolas
    │   ├── Profiles
    │   │   └── personal
    │   ├── Apps
    │   │   ├── artcraft
    │   │   ├── bat
    │   │   ├── cspell
    │   │   ├── firefox
    │   │   ├── firefox-developer-edition
    │   │   ├── glow
    │   │   ├── irssi
    │   │   ├── newsboat
    │   │   ├── obs
    │   │   ├── wechat
    │   │   ├── yazi
    │   │   └── zoxide
    │   ├── Packages
    │   │   ├── bat
    │   │   ├── btop
    │   │   ├── cbonsai
    │   │   ├── cmatrix
    │   │   ├── ctop
    │   │   ├── fzf
    │   │   ├── glab
    │   │   ├── glow
    │   │   ├── gws-tui
    │   │   ├── htop
    │   │   ├── lynx
    │   │   ├── newsboat
    │   │   ├── nyancat
    │   │   ├── pipes
    │   │   ├── tuxedo
    │   │   ├── typescript
    │   │   ├── yazi
    │   │   └── zoxide
```

</details>

<details>
<summary><code>outer-heaven</code> · work</summary>

```text
outer-heaven
├── Host modules
│   ├── applicationModules.cliamp
│   ├── applicationModules.google-colab-cli
│   ├── applicationModules.jira
│   ├── applicationModules.matcha
│   ├── applicationModules.ollama
│   ├── applicationModules.tuifeed
│   ├── commonModules.secret-dotfiles
│   ├── commonModules.shared-secrets
│   ├── darwinModules.bruno
│   ├── darwinModules.dbeaver
│   ├── darwinModules.linux-builder
│   ├── darwinModules.tiling
│   ├── darwinModules.workstation-base
│   ├── profileModules.aws-credentials
│   ├── profileModules.company
│   ├── profileModules.grainger
│   ├── profileModules.latam
│   ├── profileModules.outer-heaven-workspaces
│   ├── profileModules.thoughtworks
│   └── profileModules.work
├── Host packages
│   ├── Apps
│   │   ├── beeptui
│   │   ├── bruno
│   │   ├── claude-code
│   │   ├── cliamp
│   │   ├── codex
│   │   ├── dbeaver
│   │   ├── gcloud
│   │   ├── gemini-cli
│   │   ├── ghostty
│   │   ├── github-cli
│   │   ├── glados-tts
│   │   ├── google-colab-cli
│   │   ├── halloy
│   │   ├── handy
│   │   ├── jira
│   │   ├── llama
│   │   ├── matcha
│   │   ├── nchat
│   │   ├── neovim
│   │   ├── obsidian
│   │   ├── opencode
│   │   ├── point-reader
│   │   ├── qmk
│   │   ├── tailscale-core
│   │   ├── tailscale-gui
│   │   ├── terminal-zsh
│   │   ├── tuifeed
│   │   ├── weechat
│   │   └── wezterm
│   ├── Packages
│   │   ├── SonyBridge
│   │   ├── actionlint
│   │   ├── aerospace
│   │   ├── agnix-lsp
│   │   ├── ai
│   │   ├── ai-embed
│   │   ├── ai-image
│   │   ├── ai-model
│   │   ├── ai-route
│   │   ├── ai-server
│   │   ├── ai-speak
│   │   ├── ai-transcribe
│   │   ├── ai-vision
│   │   ├── alejandra
│   │   ├── argo-workflows
│   │   ├── argocd
│   │   ├── argocd-autopilot
│   │   ├── audio-back
│   │   ├── audio-desktop
│   │   ├── audio-remote
│   │   ├── avr-gcc-wrapper
│   │   ├── avrdude
│   │   ├── awscli2
│   │   ├── bash-interactive
│   │   ├── beeptui
│   │   ├── black
│   │   ├── brew
│   │   ├── bun
│   │   ├── bundler
│   │   ├── cachix
│   │   ├── cargo
│   │   ├── cargo-audit
│   │   ├── cargo-watch
│   │   ├── cfn-lint
│   │   ├── checkstyle
│   │   ├── claude-code
│   │   ├── cliamp
│   │   ├── clippy
│   │   ├── cocoapods
│   │   ├── codex
│   │   ├── cspell-language-server
│   │   ├── curl
│   │   ├── darwin-help
│   │   ├── darwin-manpages
│   │   ├── darwin-manual-html
│   │   ├── darwin-option
│   │   ├── darwin-rebuild
│   │   ├── darwin-uninstaller
│   │   ├── darwin-version
│   │   ├── delve
│   │   ├── deno
│   │   ├── devenv
│   │   ├── dfu-util
│   │   ├── docker
│   │   ├── docker-compose
│   │   ├── docker-credential-helpers
│   │   ├── duf
│   │   ├── efm-langserver
│   │   ├── eslint
│   │   ├── fastfetch
│   │   ├── fastlane
│   │   ├── fd
│   │   ├── ffmpeg
│   │   ├── fzf
│   │   ├── gama-tui
│   │   ├── gawk
│   │   ├── gcc-arm-embedded
│   │   ├── gcc-wrapper
│   │   ├── gdu
│   │   ├── gemini-cli
│   │   ├── gh
│   │   ├── gh-dash
│   │   ├── ghostscript
│   │   ├── git
│   │   ├── gitlab-ci-ls
│   │   ├── glados-agent
│   │   ├── glados-say
│   │   ├── gnumake
│   │   ├── gnupg
│   │   ├── go
│   │   ├── golangci-lint
│   │   ├── google-cloud-sdk-565.0.0
│   │   ├── google-java-format
│   │   ├── gopls
│   │   ├── gotools
│   │   ├── gradle
│   │   ├── groovy
│   │   ├── groovy-language-server
│   │   ├── imagemagick
│   │   ├── janitor
│   │   ├── jdt-language-server
│   │   ├── jira-cli-go
│   │   ├── jq
│   │   ├── k9s
│   │   ├── kubectl
│   │   ├── kubectx
│   │   ├── kubernetes-helm
│   │   ├── kustomize
│   │   ├── lazydocker
│   │   ├── lazygit
│   │   ├── lazyjira
│   │   ├── lazysql
│   │   ├── llama-cpp
│   │   ├── lua
│   │   ├── lua-language-server
│   │   ├── matcha
│   │   ├── maven
│   │   ├── mermaid-cli
│   │   ├── mpv-with-scripts
│   │   ├── nchat
│   │   ├── neovim
│   │   ├── nix
│   │   ├── nix-info
│   │   ├── nix-zsh-completions
│   │   ├── nixd
│   │   ├── nodejs
│   │   ├── npm-check-updates
│   │   ├── oh-my-posh
│   │   ├── ollama
│   │   ├── opencode
│   │   ├── opentofu
│   │   ├── pandoc-cli
│   │   ├── pinentry
│   │   ├── piper-train
│   │   ├── pngpaste
│   │   ├── pnpm
│   │   ├── podman
│   │   ├── podman-compose
│   │   ├── poetry
│   │   ├── point-reader
│   │   ├── pre-commit
│   │   ├── prettier
│   │   ├── pulumi
│   │   ├── pyright
│   │   ├── python3
│   │   ├── python3-3.13.18-env
│   │   ├── qmk
│   │   ├── rclone
│   │   ├── ripgrep
│   │   ├── rubocop
│   │   ├── ruby
│   │   ├── ruby-lsp
│   │   ├── ruff
│   │   ├── rust-analyzer
│   │   ├── rustc
│   │   ├── rustfmt
│   │   ├── sops
│   │   ├── ssm-session-manager-plugin
│   │   ├── stow
│   │   ├── stylua
│   │   ├── swiftformat
│   │   ├── swiftlint
│   │   ├── switchaudio-osx
│   │   ├── tailscale
│   │   ├── taplo
│   │   ├── tdf
│   │   ├── terminal-notifier
│   │   ├── terraform-ls
│   │   ├── texinfo-interactive
│   │   ├── texlive-2025-r78234-final-env
│   │   ├── tflint
│   │   ├── tfsec
│   │   ├── thefuck
│   │   ├── tmux
│   │   ├── tree-sitter
│   │   ├── tuifeed
│   │   ├── tuist
│   │   ├── typescript
│   │   ├── typescript-language-server
│   │   ├── unzip
│   │   ├── uv
│   │   ├── vscode-langservers-extracted
│   │   ├── weather
│   │   ├── weechat-bin-env
│   │   ├── wget
│   │   ├── wthrr
│   │   ├── xcodes
│   │   ├── yaml-language-server
│   │   ├── zsh
│   │   ├── zstd
│   │   └── zulu-ca-jdk
│   ├── Casks
│   │   ├── beeper
│   │   ├── bruno
│   │   ├── chatgpt
│   │   ├── claude
│   │   ├── dbeaver-community
│   │   ├── eqmac
│   │   ├── ferdium
│   │   ├── firefox
│   │   ├── firefox@developer-edition
│   │   ├── ghostty
│   │   ├── google-chrome
│   │   ├── halloy
│   │   ├── handy
│   │   ├── iterm2
│   │   ├── miniconda
│   │   ├── obsidian
│   │   ├── okta-verify
│   │   ├── openlens
│   │   ├── openlogi
│   │   ├── qmk-toolbox
│   │   ├── reminders-menubar
│   │   ├── tailscale-app
│   │   ├── tigervnc
│   │   ├── typora
│   │   ├── wezterm
│   │   ├── zen
│   │   └── zoom
│   ├── Brews
│   │   ├── espeak-ng
│   │   ├── google-colab-cli
│   │   ├── googleworkspace-cli
│   │   ├── mas
│   │   └── xcode-build-server
└── Users
    ├── glados
    │   ├── Profiles
    │   │   └── glados
    │   ├── Apps
    │   │   └── None
    │   ├── Packages
    │   │   └── None
    ├── nicolas
    │   ├── Profiles
    │   │   └── work
    │   ├── Apps
    │   │   ├── aws-cli
    │   │   ├── bat
    │   │   ├── cspell
    │   │   ├── firefox
    │   │   ├── firefox-developer-edition
    │   │   ├── gitlab-cli
    │   │   ├── glow
    │   │   ├── irssi
    │   │   ├── newsboat
    │   │   ├── wechat
    │   │   ├── yazi
    │   │   └── zoxide
    │   ├── Packages
    │   │   ├── bat
    │   │   ├── btop
    │   │   ├── cbonsai
    │   │   ├── cmatrix
    │   │   ├── ctop
    │   │   ├── fzf
    │   │   ├── glab
    │   │   ├── glow
    │   │   ├── gws-tui
    │   │   ├── htop
    │   │   ├── lynx
    │   │   ├── newsboat
    │   │   ├── nyancat
    │   │   ├── pipes
    │   │   ├── tuxedo
    │   │   ├── typescript
    │   │   ├── yazi
    │   │   └── zoxide
```

</details>

### NixOS · aarch64-linux

<details>
<summary><code>aperture-bootstrap</code> · root</summary>

```text
aperture-bootstrap
├── Host modules
│   ├── profileModules.root
│   └── rpiModules.bootstrap-rpi5
├── Host packages
│   ├── Apps
│   │   └── None
│   ├── Packages
│   │   ├── acl
│   │   ├── attr
│   │   ├── bash-interactive
│   │   ├── bcache-tools
│   │   ├── bind
│   │   ├── bzip2
│   │   ├── ccrypt
│   │   ├── coreutils-full
│   │   ├── cpio
│   │   ├── cryptsetup
│   │   ├── curl
│   │   ├── dbus
│   │   ├── dbus-broker
│   │   ├── ddrescue
│   │   ├── dhcpcd
│   │   ├── diffutils
│   │   ├── disko
│   │   ├── dosfstools
│   │   ├── e2fsprogs
│   │   ├── efibootmgr
│   │   ├── efivar
│   │   ├── findutils
│   │   ├── fontconfig
│   │   ├── fuse
│   │   ├── gawk
│   │   ├── git
│   │   ├── glibc
│   │   ├── glibc-locales
│   │   ├── gnugrep
│   │   ├── gnused
│   │   ├── gnutar
│   │   ├── gptfdisk
│   │   ├── gzip
│   │   ├── hdparm
│   │   ├── hicolor-icon-theme
│   │   ├── hostname-debian
│   │   ├── iproute2
│   │   ├── iptables
│   │   ├── iputils
│   │   ├── jq
│   │   ├── kbd
│   │   ├── kexec-tools
│   │   ├── kmod
│   │   ├── less
│   │   ├── libcap
│   │   ├── libressl
│   │   ├── linux-pam
│   │   ├── lvm2
│   │   ├── man-db
│   │   ├── mkpasswd
│   │   ├── ms-sys
│   │   ├── mtools
│   │   ├── nano
│   │   ├── ncurses
│   │   ├── nix
│   │   ├── nix-bash-completions
│   │   ├── nix-info
│   │   ├── nixos-build-vms
│   │   ├── nixos-enter
│   │   ├── nixos-firewall-tool
│   │   ├── nixos-generate-config
│   │   ├── nixos-install
│   │   ├── nixos-option
│   │   ├── nixos-rebuild-ng
│   │   ├── nixos-version
│   │   ├── nvme-cli
│   │   ├── openresolv
│   │   ├── openssh
│   │   ├── parted
│   │   ├── patch
│   │   ├── pciutils
│   │   ├── perl
│   │   ├── procps
│   │   ├── rsync
│   │   ├── screen
│   │   ├── sdparm
│   │   ├── shadow
│   │   ├── shared-mime-info
│   │   ├── smartmontools
│   │   ├── socat
│   │   ├── sound-theme-freedesktop
│   │   ├── sshfs-fuse
│   │   ├── strace
│   │   ├── sudo
│   │   ├── systemd
│   │   ├── tcpdump
│   │   ├── testdisk
│   │   ├── thefuck
│   │   ├── time
│   │   ├── unzip
│   │   ├── usbutils
│   │   ├── util-linux
│   │   ├── vim
│   │   ├── w3m
│   │   ├── which
│   │   ├── wpa_supplicant
│   │   ├── xz
│   │   ├── zip
│   │   └── zstd
│   ├── Casks
│   │   └── None
│   ├── Brews
│   │   └── None
└── Users
    ├── root
    │   ├── Profiles
    │   │   └── root
    │   ├── Apps
    │   │   └── None
    │   ├── Packages
    │   │   └── None
```

</details>

<details>
<summary><code>aperture-science</code> · nicolas</summary>

```text
aperture-science
├── Host modules
│   ├── applicationModules.ai
│   ├── applicationModules.github-cli
│   ├── applicationModules.handy
│   ├── applicationModules.neovim
│   ├── applicationModules.remote-touchpad
│   ├── applicationModules.tailscale.core
│   ├── applicationModules.terminal-zsh
│   ├── applicationModules.ub-mode
│   ├── commonModules.agent-wiki
│   ├── commonModules.apps
│   ├── commonModules.claude-hooks
│   ├── commonModules.dotfiles
│   ├── commonModules.host-secrets
│   ├── commonModules.settings
│   ├── commonModules.shared-plain
│   ├── commonModules.userProfiles
│   ├── commonModules.wallpaper
│   ├── commonModules.weather
│   ├── nixosModules.base-machine
│   ├── nixosModules.firefox
│   ├── nixosModules.hyprland-desktop
│   ├── nixosModules.nix-anywhere
│   ├── nixosModules.wezterm
│   ├── nixosModules.wifi
│   ├── profileModules.aws-credentials
│   ├── profileModules.nicolas
│   ├── profileModules.terminal-tools
│   ├── rpiModules.base
│   ├── rpiModules.disko-nvme
│   ├── rpiModules.hardware-rpi5
│   └── rpiModules.performance
├── Host packages
│   ├── Apps
│   │   ├── github-cli
│   │   ├── handy
│   │   ├── neovim
│   │   ├── opencode
│   │   ├── remote-touchpad
│   │   ├── tailscale-core
│   │   ├── terminal-zsh
│   │   ├── ub-mode
│   │   └── wezterm
│   ├── Packages
│   │   ├── acl
│   │   ├── actionlint
│   │   ├── agnix-lsp
│   │   ├── ai
│   │   ├── ai-embed
│   │   ├── ai-image
│   │   ├── ai-model
│   │   ├── ai-route
│   │   ├── ai-server
│   │   ├── ai-speak
│   │   ├── ai-transcribe
│   │   ├── ai-vision
│   │   ├── alejandra
│   │   ├── attr
│   │   ├── avahi
│   │   ├── awww
│   │   ├── bash-interactive
│   │   ├── bcache-tools
│   │   ├── bind
│   │   ├── btop
│   │   ├── bzip2
│   │   ├── cachix
│   │   ├── cargo
│   │   ├── coreutils-full
│   │   ├── cpio
│   │   ├── crapper
│   │   ├── cspell-language-server
│   │   ├── curl
│   │   ├── dbus
│   │   ├── dbus-broker
│   │   ├── dconf
│   │   ├── dhcpcd
│   │   ├── diffutils
│   │   ├── disko
│   │   ├── dolphin
│   │   ├── dosfstools
│   │   ├── dryer
│   │   ├── e2fsprogs
│   │   ├── efm-langserver
│   │   ├── fastfetch
│   │   ├── fd
│   │   ├── ffmpeg
│   │   ├── findutils
│   │   ├── fontconfig
│   │   ├── foot
│   │   ├── fuse
│   │   ├── fzf
│   │   ├── gama-tui
│   │   ├── gawk
│   │   ├── gcc-wrapper
│   │   ├── gh
│   │   ├── gh-dash
│   │   ├── ghostscript-with-X
│   │   ├── git
│   │   ├── gitlab-ci-ls
│   │   ├── glab
│   │   ├── glados-agent
│   │   ├── glibc
│   │   ├── glibc-locales
│   │   ├── gnugrep
│   │   ├── gnumake
│   │   ├── gnused
│   │   ├── gnutar
│   │   ├── go
│   │   ├── grim
│   │   ├── gzip
│   │   ├── handy
│   │   ├── hicolor-icon-theme
│   │   ├── hostname-debian
│   │   ├── htop
│   │   ├── hyprland
│   │   ├── hyprpaper
│   │   ├── imagemagick
│   │   ├── iproute2
│   │   ├── iptables
│   │   ├── iputils
│   │   ├── jq
│   │   ├── kbd
│   │   ├── kexec-tools
│   │   ├── kmod
│   │   ├── lazygit
│   │   ├── lazysql
│   │   ├── ld-library-path
│   │   ├── less
│   │   ├── libcap
│   │   ├── libressl
│   │   ├── linux-pam
│   │   ├── lua
│   │   ├── lua-language-server
│   │   ├── lvm2
│   │   ├── man-db
│   │   ├── mermaid-cli
│   │   ├── mkpasswd
│   │   ├── mpv-with-scripts
│   │   ├── mtools
│   │   ├── mutator
│   │   ├── nano
│   │   ├── ncurses
│   │   ├── neovim
│   │   ├── nerd-fonts-jetbrains-mono
│   │   ├── nix
│   │   ├── nix-bash-completions
│   │   ├── nix-info
│   │   ├── nix-zsh-completions
│   │   ├── nixd
│   │   ├── nixos-build-vms
│   │   ├── nixos-enter
│   │   ├── nixos-firewall-tool
│   │   ├── nixos-generate-config
│   │   ├── nixos-icons
│   │   ├── nixos-install
│   │   ├── nixos-option
│   │   ├── nixos-rebuild-ng
│   │   ├── nixos-version
│   │   ├── nodejs
│   │   ├── obsidian
│   │   ├── oh-my-posh
│   │   ├── opencode
│   │   ├── openjdk
│   │   ├── openresolv
│   │   ├── openssh
│   │   ├── pandoc-cli
│   │   ├── patch
│   │   ├── pciutils
│   │   ├── perl
│   │   ├── pipewire
│   │   ├── polkit
│   │   ├── procps
│   │   ├── python3
│   │   ├── rclone
│   │   ├── remote-touchpad
│   │   ├── ripgrep
│   │   ├── rofi
│   │   ├── rsync
│   │   ├── rtkit
│   │   ├── rustc
│   │   ├── sdnotify-wrapper
│   │   ├── seatd
│   │   ├── shadow
│   │   ├── shared-mime-info
│   │   ├── slurp
│   │   ├── sops
│   │   ├── sound-theme-freedesktop
│   │   ├── speech-dispatcher
│   │   ├── stow
│   │   ├── strace
│   │   ├── stylua
│   │   ├── sudo
│   │   ├── systemd
│   │   ├── tailscale
│   │   ├── taplo
│   │   ├── tdf
│   │   ├── terraform
│   │   ├── texlive-2025-r78234-final-env
│   │   ├── thefuck
│   │   ├── time
│   │   ├── tmux
│   │   ├── tree-sitter
│   │   ├── uml-viewer
│   │   ├── unzip
│   │   ├── util-linux
│   │   ├── vim
│   │   ├── waybar
│   │   ├── wayvnc
│   │   ├── weather
│   │   ├── wezterm
│   │   ├── wget
│   │   ├── which
│   │   ├── wireplumber
│   │   ├── wl-clipboard
│   │   ├── wofi
│   │   ├── wpa_supplicant
│   │   ├── wthrr
│   │   ├── wtype
│   │   ├── xclip
│   │   ├── xdg-desktop-portal
│   │   ├── xdg-desktop-portal-gtk
│   │   ├── xdg-desktop-portal-hyprland
│   │   ├── xdg-utils
│   │   ├── xwayland
│   │   ├── xz
│   │   ├── yaml-language-server
│   │   ├── zsh
│   │   └── zstd
│   ├── Casks
│   │   └── None
│   ├── Brews
│   │   └── None
└── Users
    ├── nicolas
    │   ├── Profiles
    │   │   └── nicolas
    │   ├── Apps
    │   │   ├── bat
    │   │   ├── firefox
    │   │   ├── newsboat
    │   │   ├── wechat
    │   │   ├── yazi
    │   │   └── zoxide
    │   ├── Packages
    │   │   ├── bat
    │   │   ├── cbonsai
    │   │   ├── cmatrix
    │   │   ├── firefox
    │   │   ├── fzf
    │   │   ├── gws-tui
    │   │   ├── newsboat
    │   │   ├── nyancat
    │   │   ├── pipes
    │   │   ├── tuxedo
    │   │   ├── uv
    │   │   ├── yazi
    │   │   └── zoxide
```

</details>

<details>
<summary><code>black-mesa</code> · nicolas-pihole</summary>

```text
black-mesa
├── Host modules
│   ├── applicationModules.kvm
│   ├── applicationModules.pihole
│   ├── applicationModules.tailscale.core
│   ├── applicationModules.tofu-dns
│   ├── commonModules.agent-wiki
│   ├── commonModules.apps
│   ├── commonModules.claude-hooks
│   ├── commonModules.dotfiles
│   ├── commonModules.git-identity
│   ├── commonModules.host-secrets
│   ├── commonModules.settings
│   ├── commonModules.sops-gpg
│   ├── commonModules.userProfiles
│   ├── nixosModules.base-machine
│   ├── nixosModules.keyboard
│   ├── nixosModules.wifi
│   ├── profileModules.pihole
│   ├── profileModules.terminal-tools
│   ├── rpiModules.base
│   ├── rpiModules.performance
│   └── rpiModules.sd-zero2w
├── Host packages
│   ├── Apps
│   │   └── tailscale-core
│   ├── Packages
│   │   ├── acl
│   │   ├── attr
│   │   ├── bash-interactive
│   │   ├── bcache-tools
│   │   ├── bind
│   │   ├── bzip2
│   │   ├── ccrypt
│   │   ├── coreutils-full
│   │   ├── cpio
│   │   ├── cryptsetup
│   │   ├── curl
│   │   ├── dbus
│   │   ├── dbus-broker
│   │   ├── ddrescue
│   │   ├── dhcpcd
│   │   ├── diffutils
│   │   ├── disko
│   │   ├── dosfstools
│   │   ├── e2fsprogs
│   │   ├── efibootmgr
│   │   ├── efivar
│   │   ├── findutils
│   │   ├── fontconfig
│   │   ├── fuse
│   │   ├── gawk
│   │   ├── git
│   │   ├── glibc
│   │   ├── glibc-locales
│   │   ├── gnugrep
│   │   ├── gnupg
│   │   ├── gnused
│   │   ├── gnutar
│   │   ├── gptfdisk
│   │   ├── gzip
│   │   ├── hdparm
│   │   ├── hicolor-icon-theme
│   │   ├── hostname-debian
│   │   ├── iproute2
│   │   ├── iptables
│   │   ├── iputils
│   │   ├── jq
│   │   ├── kbd
│   │   ├── kexec-tools
│   │   ├── kmod
│   │   ├── ld-library-path
│   │   ├── less
│   │   ├── libcap
│   │   ├── libressl
│   │   ├── linux-pam
│   │   ├── lvm2
│   │   ├── man-db
│   │   ├── mkpasswd
│   │   ├── ms-sys
│   │   ├── mtools
│   │   ├── nano
│   │   ├── ncurses
│   │   ├── nix
│   │   ├── nix-bash-completions
│   │   ├── nix-info
│   │   ├── nixos-build-vms
│   │   ├── nixos-enter
│   │   ├── nixos-firewall-tool
│   │   ├── nixos-generate-config
│   │   ├── nixos-install
│   │   ├── nixos-option
│   │   ├── nixos-rebuild-ng
│   │   ├── nixos-version
│   │   ├── nvme-cli
│   │   ├── openresolv
│   │   ├── openssh
│   │   ├── parted
│   │   ├── patch
│   │   ├── pciutils
│   │   ├── perl
│   │   ├── podman
│   │   ├── procps
│   │   ├── rsync
│   │   ├── screen
│   │   ├── sdparm
│   │   ├── shadow
│   │   ├── shared-mime-info
│   │   ├── smartmontools
│   │   ├── socat
│   │   ├── sound-theme-freedesktop
│   │   ├── sshfs-fuse
│   │   ├── stow
│   │   ├── strace
│   │   ├── sudo
│   │   ├── systemd
│   │   ├── tailscale
│   │   ├── tcpdump
│   │   ├── testdisk
│   │   ├── thefuck
│   │   ├── time
│   │   ├── unzip
│   │   ├── usbutils
│   │   ├── ustreamer
│   │   ├── util-linux
│   │   ├── v4l-utils
│   │   ├── vim
│   │   ├── w3m
│   │   ├── which
│   │   ├── wpa_supplicant
│   │   ├── xz
│   │   ├── zip
│   │   └── zstd
│   ├── Casks
│   │   └── None
│   ├── Brews
│   │   └── None
└── Users
    ├── pihole
    │   ├── Profiles
    │   │   └── nicolas-pihole
    │   ├── Apps
    │   │   ├── bat
    │   │   ├── yazi
    │   │   └── zoxide
    │   ├── Packages
    │   │   ├── bat
    │   │   ├── cbonsai
    │   │   ├── cmatrix
    │   │   ├── fzf
    │   │   ├── gws-tui
    │   │   ├── nyancat
    │   │   ├── pipes
    │   │   ├── tuxedo
    │   │   ├── uv
    │   │   ├── yazi
    │   │   └── zoxide
```

</details>

<details>
<summary><code>marco</code> · root</summary>

```text
marco
├── Host modules
│   ├── nixosModules.travel-router
│   ├── profileModules.root
│   ├── rpiModules.base
│   └── rpiModules.sd-pi5
├── Host packages
│   ├── Apps
│   │   └── None
│   ├── Packages
│   │   ├── acl
│   │   ├── attr
│   │   ├── bash-interactive
│   │   ├── bcache-tools
│   │   ├── bind
│   │   ├── bzip2
│   │   ├── ccrypt
│   │   ├── coreutils-full
│   │   ├── cpio
│   │   ├── cryptsetup
│   │   ├── curl
│   │   ├── dbus
│   │   ├── dbus-broker
│   │   ├── ddrescue
│   │   ├── diffutils
│   │   ├── disko
│   │   ├── dosfstools
│   │   ├── e2fsprogs
│   │   ├── efibootmgr
│   │   ├── efivar
│   │   ├── findutils
│   │   ├── fontconfig
│   │   ├── fuse
│   │   ├── gawk
│   │   ├── git
│   │   ├── glibc
│   │   ├── glibc-locales
│   │   ├── gnugrep
│   │   ├── gnused
│   │   ├── gnutar
│   │   ├── gptfdisk
│   │   ├── gzip
│   │   ├── hdparm
│   │   ├── hicolor-icon-theme
│   │   ├── hostname-debian
│   │   ├── iproute2
│   │   ├── iptables
│   │   ├── iputils
│   │   ├── iw
│   │   ├── jq
│   │   ├── kbd
│   │   ├── kexec-tools
│   │   ├── kmod
│   │   ├── less
│   │   ├── libcap
│   │   ├── libressl
│   │   ├── linux-pam
│   │   ├── lvm2
│   │   ├── man-db
│   │   ├── mkpasswd
│   │   ├── modemmanager
│   │   ├── ms-sys
│   │   ├── mtools
│   │   ├── nano
│   │   ├── ncurses
│   │   ├── networkmanager
│   │   ├── nix
│   │   ├── nix-bash-completions
│   │   ├── nix-info
│   │   ├── nixos-build-vms
│   │   ├── nixos-enter
│   │   ├── nixos-firewall-tool
│   │   ├── nixos-generate-config
│   │   ├── nixos-install
│   │   ├── nixos-option
│   │   ├── nixos-rebuild-ng
│   │   ├── nixos-version
│   │   ├── nvme-cli
│   │   ├── openresolv
│   │   ├── openssh
│   │   ├── parted
│   │   ├── patch
│   │   ├── pciutils
│   │   ├── perl
│   │   ├── polkit
│   │   ├── procps
│   │   ├── rsync
│   │   ├── screen
│   │   ├── sdparm
│   │   ├── shadow
│   │   ├── shared-mime-info
│   │   ├── smartmontools
│   │   ├── socat
│   │   ├── sound-theme-freedesktop
│   │   ├── sshfs-fuse
│   │   ├── strace
│   │   ├── sudo
│   │   ├── systemd
│   │   ├── tailscale
│   │   ├── tcpdump
│   │   ├── testdisk
│   │   ├── thefuck
│   │   ├── time
│   │   ├── unzip
│   │   ├── usbutils
│   │   ├── util-linux
│   │   ├── vim
│   │   ├── w3m
│   │   ├── which
│   │   ├── wpa_supplicant
│   │   ├── xz
│   │   ├── zip
│   │   └── zstd
│   ├── Casks
│   │   └── None
│   ├── Brews
│   │   └── None
└── Users
    ├── root
    │   ├── Profiles
    │   │   └── root
    │   ├── Apps
    │   │   └── None
    │   ├── Packages
    │   │   └── None
```

</details>

<details>
<summary><code>polo</code> · root</summary>

```text
polo
├── Host modules
│   ├── nixosModules.travel-router
│   ├── profileModules.root
│   ├── rpiModules.base
│   └── rpiModules.sd-zero2w
├── Host packages
│   ├── Apps
│   │   └── None
│   ├── Packages
│   │   ├── acl
│   │   ├── attr
│   │   ├── bash-interactive
│   │   ├── bcache-tools
│   │   ├── bind
│   │   ├── bzip2
│   │   ├── ccrypt
│   │   ├── coreutils-full
│   │   ├── cpio
│   │   ├── cryptsetup
│   │   ├── curl
│   │   ├── dbus
│   │   ├── dbus-broker
│   │   ├── ddrescue
│   │   ├── dhcpcd
│   │   ├── diffutils
│   │   ├── disko
│   │   ├── dosfstools
│   │   ├── e2fsprogs
│   │   ├── efibootmgr
│   │   ├── efivar
│   │   ├── findutils
│   │   ├── fontconfig
│   │   ├── fuse
│   │   ├── gawk
│   │   ├── git
│   │   ├── glibc
│   │   ├── glibc-locales
│   │   ├── gnugrep
│   │   ├── gnused
│   │   ├── gnutar
│   │   ├── gptfdisk
│   │   ├── gzip
│   │   ├── hdparm
│   │   ├── hicolor-icon-theme
│   │   ├── hostname-debian
│   │   ├── iproute2
│   │   ├── iptables
│   │   ├── iputils
│   │   ├── iw
│   │   ├── jq
│   │   ├── kbd
│   │   ├── kexec-tools
│   │   ├── kmod
│   │   ├── less
│   │   ├── libcap
│   │   ├── libressl
│   │   ├── linux-pam
│   │   ├── lvm2
│   │   ├── man-db
│   │   ├── mkpasswd
│   │   ├── ms-sys
│   │   ├── mtools
│   │   ├── nano
│   │   ├── ncurses
│   │   ├── nix
│   │   ├── nix-bash-completions
│   │   ├── nix-info
│   │   ├── nixos-build-vms
│   │   ├── nixos-enter
│   │   ├── nixos-firewall-tool
│   │   ├── nixos-generate-config
│   │   ├── nixos-install
│   │   ├── nixos-option
│   │   ├── nixos-rebuild-ng
│   │   ├── nixos-version
│   │   ├── nvme-cli
│   │   ├── openresolv
│   │   ├── openssh
│   │   ├── parted
│   │   ├── patch
│   │   ├── pciutils
│   │   ├── perl
│   │   ├── procps
│   │   ├── rsync
│   │   ├── screen
│   │   ├── sdparm
│   │   ├── shadow
│   │   ├── shared-mime-info
│   │   ├── smartmontools
│   │   ├── socat
│   │   ├── sound-theme-freedesktop
│   │   ├── sshfs-fuse
│   │   ├── strace
│   │   ├── sudo
│   │   ├── systemd
│   │   ├── tailscale
│   │   ├── tcpdump
│   │   ├── testdisk
│   │   ├── thefuck
│   │   ├── time
│   │   ├── unzip
│   │   ├── usbutils
│   │   ├── util-linux
│   │   ├── vim
│   │   ├── w3m
│   │   ├── which
│   │   ├── xz
│   │   ├── zip
│   │   └── zstd
│   ├── Casks
│   │   └── None
│   ├── Brews
│   │   └── None
└── Users
    ├── root
    │   ├── Profiles
    │   │   └── root
    │   ├── Apps
    │   │   └── None
    │   ├── Packages
    │   │   └── None
```

</details>

<details>
<summary><code>valve</code> · root</summary>

```text
valve
├── Host modules
│   ├── commonModules.agent-wiki
│   ├── commonModules.apps
│   ├── commonModules.claude-hooks
│   ├── commonModules.dotfiles
│   ├── commonModules.settings
│   ├── profileModules.root
│   ├── profileModules.terminal-tools
│   ├── rpiModules.base
│   └── rpiModules.sd-pi5
├── Host packages
│   ├── Apps
│   │   └── None
│   ├── Packages
│   │   ├── acl
│   │   ├── attr
│   │   ├── bash-interactive
│   │   ├── bcache-tools
│   │   ├── bind
│   │   ├── bzip2
│   │   ├── ccrypt
│   │   ├── coreutils-full
│   │   ├── cpio
│   │   ├── cryptsetup
│   │   ├── curl
│   │   ├── dbus
│   │   ├── dbus-broker
│   │   ├── ddrescue
│   │   ├── dhcpcd
│   │   ├── diffutils
│   │   ├── disko
│   │   ├── dosfstools
│   │   ├── e2fsprogs
│   │   ├── efibootmgr
│   │   ├── efivar
│   │   ├── findutils
│   │   ├── fontconfig
│   │   ├── fuse
│   │   ├── gawk
│   │   ├── git
│   │   ├── glibc
│   │   ├── glibc-locales
│   │   ├── gnugrep
│   │   ├── gnused
│   │   ├── gnutar
│   │   ├── gptfdisk
│   │   ├── gzip
│   │   ├── hdparm
│   │   ├── hicolor-icon-theme
│   │   ├── hostname-debian
│   │   ├── iproute2
│   │   ├── iptables
│   │   ├── iputils
│   │   ├── jq
│   │   ├── kbd
│   │   ├── kexec-tools
│   │   ├── kmod
│   │   ├── less
│   │   ├── libcap
│   │   ├── libressl
│   │   ├── linux-pam
│   │   ├── lvm2
│   │   ├── man-db
│   │   ├── mkpasswd
│   │   ├── ms-sys
│   │   ├── mtools
│   │   ├── nano
│   │   ├── ncurses
│   │   ├── nix
│   │   ├── nix-bash-completions
│   │   ├── nix-info
│   │   ├── nixos-build-vms
│   │   ├── nixos-enter
│   │   ├── nixos-firewall-tool
│   │   ├── nixos-generate-config
│   │   ├── nixos-install
│   │   ├── nixos-option
│   │   ├── nixos-rebuild-ng
│   │   ├── nixos-version
│   │   ├── nvme-cli
│   │   ├── openresolv
│   │   ├── openssh
│   │   ├── parted
│   │   ├── patch
│   │   ├── pciutils
│   │   ├── perl
│   │   ├── procps
│   │   ├── rsync
│   │   ├── screen
│   │   ├── sdparm
│   │   ├── shadow
│   │   ├── shared-mime-info
│   │   ├── smartmontools
│   │   ├── socat
│   │   ├── sound-theme-freedesktop
│   │   ├── sshfs-fuse
│   │   ├── stow
│   │   ├── strace
│   │   ├── sudo
│   │   ├── systemd
│   │   ├── tcpdump
│   │   ├── testdisk
│   │   ├── thefuck
│   │   ├── time
│   │   ├── unzip
│   │   ├── usbutils
│   │   ├── util-linux
│   │   ├── vim
│   │   ├── w3m
│   │   ├── which
│   │   ├── xz
│   │   ├── zip
│   │   └── zstd
│   ├── Casks
│   │   └── None
│   ├── Brews
│   │   └── None
└── Users
    ├── root
    │   ├── Profiles
    │   │   └── root
    │   ├── Apps
    │   │   ├── bat
    │   │   ├── yazi
    │   │   └── zoxide
    │   ├── Packages
    │   │   ├── bat
    │   │   ├── cbonsai
    │   │   ├── cmatrix
    │   │   ├── fzf
    │   │   ├── gws-tui
    │   │   ├── nyancat
    │   │   ├── pipes
    │   │   ├── tuxedo
    │   │   ├── uv
    │   │   ├── yazi
    │   │   └── zoxide
```

</details>

### NixOS · x86_64-linux

<details>
<summary><code>linux-bootstrap</code> · root</summary>

```text
linux-bootstrap
├── Host modules
│   ├── commonModules.arch.nixos.x64
│   ├── commonModules.authorized-keys
│   ├── commonModules.network
│   ├── commonModules.thefuck
│   └── profileModules.root
├── Host packages
│   ├── Apps
│   │   └── None
│   ├── Packages
│   │   ├── acl
│   │   ├── attr
│   │   ├── bash-interactive
│   │   ├── bcache-tools
│   │   ├── bind
│   │   ├── btrfs-progs
│   │   ├── bzip2
│   │   ├── ccrypt
│   │   ├── cifs-utils
│   │   ├── coreutils-full
│   │   ├── cpio
│   │   ├── cryptsetup
│   │   ├── curl
│   │   ├── dbus
│   │   ├── dbus-broker
│   │   ├── ddrescue
│   │   ├── diffutils
│   │   ├── dosfstools
│   │   ├── e2fsprogs
│   │   ├── efibootmgr
│   │   ├── efivar
│   │   ├── f2fs-tools
│   │   ├── findutils
│   │   ├── fuse
│   │   ├── gawk
│   │   ├── git
│   │   ├── glibc
│   │   ├── glibc-locales
│   │   ├── gnugrep
│   │   ├── gnused
│   │   ├── gnutar
│   │   ├── gptfdisk
│   │   ├── grub
│   │   ├── gzip
│   │   ├── hdparm
│   │   ├── hostname-debian
│   │   ├── iproute2
│   │   ├── iptables
│   │   ├── iputils
│   │   ├── jq
│   │   ├── kbd
│   │   ├── kexec-tools
│   │   ├── kmod
│   │   ├── less
│   │   ├── libcap
│   │   ├── libressl
│   │   ├── linux-pam
│   │   ├── lvm2
│   │   ├── man-db
│   │   ├── mdadm
│   │   ├── mkpasswd
│   │   ├── modemmanager
│   │   ├── ms-sys
│   │   ├── mtools
│   │   ├── nano
│   │   ├── ncurses
│   │   ├── networkmanager
│   │   ├── nix
│   │   ├── nix-bash-completions
│   │   ├── nix-info
│   │   ├── nixos-build-vms
│   │   ├── nixos-configuration-reference-manpage
│   │   ├── nixos-enter
│   │   ├── nixos-firewall-tool
│   │   ├── nixos-generate-config
│   │   ├── nixos-help
│   │   ├── nixos-install
│   │   ├── nixos-manual-html
│   │   ├── nixos-option
│   │   ├── nixos-rebuild-ng
│   │   ├── nixos-version
│   │   ├── ntfs3g
│   │   ├── nvme-cli
│   │   ├── openresolv
│   │   ├── openssh
│   │   ├── parted
│   │   ├── patch
│   │   ├── pciutils
│   │   ├── polkit
│   │   ├── procps
│   │   ├── rsync
│   │   ├── screen
│   │   ├── sdparm
│   │   ├── shadow
│   │   ├── smartmontools
│   │   ├── socat
│   │   ├── sshfs-fuse
│   │   ├── sudo
│   │   ├── syslinux
│   │   ├── systemd
│   │   ├── tcpdump
│   │   ├── testdisk
│   │   ├── thefuck
│   │   ├── time
│   │   ├── unzip
│   │   ├── usbutils
│   │   ├── util-linux
│   │   ├── vim
│   │   ├── w3m
│   │   ├── which
│   │   ├── wpa_supplicant
│   │   ├── xfsprogs
│   │   ├── xz
│   │   ├── zfs
│   │   ├── zip
│   │   └── zstd
│   ├── Casks
│   │   └── None
│   ├── Brews
│   │   └── None
└── Users
    ├── root
    │   ├── Profiles
    │   │   └── root
    │   ├── Apps
    │   │   └── None
    │   ├── Packages
    │   │   └── None
```

</details>

<details>
<summary><code>motherbase</code> · nicolas-server</summary>

```text
motherbase
├── Host modules
│   ├── applicationModules.docker-host
│   ├── applicationModules.neovim
│   ├── applicationModules.podman
│   ├── applicationModules.samba-share
│   ├── applicationModules.umami
│   ├── nixosModules.disko-x86
│   ├── nixosModules.nix-anywhere
│   ├── nixosModules.x86-base
│   └── profileModules.nicolas-server
├── Host packages
│   ├── Apps
│   │   ├── docker-host
│   │   ├── neovim
│   │   ├── podman
│   │   ├── samba-share
│   │   ├── tailscale-core
│   │   └── umami
│   ├── Packages
│   │   ├── acl
│   │   ├── actionlint
│   │   ├── agnix-lsp
│   │   ├── alejandra
│   │   ├── attr
│   │   ├── avahi
│   │   ├── bash-interactive
│   │   ├── bcache-tools
│   │   ├── bind
│   │   ├── bzip2
│   │   ├── cargo
│   │   ├── coreutils-full
│   │   ├── cpio
│   │   ├── cspell-language-server
│   │   ├── curl
│   │   ├── dbus
│   │   ├── dbus-broker
│   │   ├── dhcpcd
│   │   ├── diffutils
│   │   ├── docker-compose
│   │   ├── dosfstools
│   │   ├── e2fsprogs
│   │   ├── efm-langserver
│   │   ├── fd
│   │   ├── findutils
│   │   ├── fontconfig
│   │   ├── fuse
│   │   ├── fzf
│   │   ├── gawk
│   │   ├── gcc-wrapper
│   │   ├── gh
│   │   ├── ghostscript-with-X
│   │   ├── git
│   │   ├── gitlab-ci-ls
│   │   ├── glibc
│   │   ├── glibc-locales
│   │   ├── gnugrep
│   │   ├── gnumake
│   │   ├── gnupg
│   │   ├── gnused
│   │   ├── gnutar
│   │   ├── go
│   │   ├── gzip
│   │   ├── hicolor-icon-theme
│   │   ├── hostname-debian
│   │   ├── imagemagick
│   │   ├── iproute2
│   │   ├── iptables
│   │   ├── iputils
│   │   ├── jq
│   │   ├── kbd
│   │   ├── kexec-tools
│   │   ├── kmod
│   │   ├── lazydocker
│   │   ├── lazygit
│   │   ├── ld-library-path
│   │   ├── less
│   │   ├── libcap
│   │   ├── libressl
│   │   ├── linux-pam
│   │   ├── lua-language-server
│   │   ├── lvm2
│   │   ├── man-db
│   │   ├── mermaid-cli
│   │   ├── mkpasswd
│   │   ├── mtools
│   │   ├── nano
│   │   ├── ncurses
│   │   ├── neovim
│   │   ├── nix
│   │   ├── nix-bash-completions
│   │   ├── nix-info
│   │   ├── nixd
│   │   ├── nixos-build-vms
│   │   ├── nixos-configuration-reference-manpage
│   │   ├── nixos-enter
│   │   ├── nixos-firewall-tool
│   │   ├── nixos-generate-config
│   │   ├── nixos-help
│   │   ├── nixos-install
│   │   ├── nixos-manual-html
│   │   ├── nixos-option
│   │   ├── nixos-rebuild-ng
│   │   ├── nixos-version
│   │   ├── nodejs
│   │   ├── openjdk
│   │   ├── openresolv
│   │   ├── openssh
│   │   ├── pandoc-cli
│   │   ├── patch
│   │   ├── perl
│   │   ├── podman
│   │   ├── podman-docker-compat-5.8.11
│   │   ├── procps
│   │   ├── python3
│   │   ├── ripgrep
│   │   ├── rsync
│   │   ├── rustc
│   │   ├── samba
│   │   ├── shadow
│   │   ├── shared-mime-info
│   │   ├── sound-theme-freedesktop
│   │   ├── stow
│   │   ├── strace
│   │   ├── stylua
│   │   ├── sudo
│   │   ├── systemd
│   │   ├── tailscale
│   │   ├── texinfo-interactive
│   │   ├── texlive-2025-r78234-final-env
│   │   ├── thefuck
│   │   ├── time
│   │   ├── tree-sitter
│   │   ├── unzip
│   │   ├── util-linux
│   │   ├── wget
│   │   ├── which
│   │   ├── wl-clipboard
│   │   ├── wsdd
│   │   ├── xclip
│   │   ├── xz
│   │   ├── yaml-language-server
│   │   └── zstd
│   ├── Casks
│   │   └── None
│   ├── Brews
│   │   └── None
└── Users
    ├── nicolas
    │   ├── Profiles
    │   │   └── nicolas-server
    │   ├── Apps
    │   │   ├── bat
    │   │   ├── newsboat
    │   │   ├── yazi
    │   │   └── zoxide
    │   ├── Packages
    │   │   ├── bat
    │   │   ├── cbonsai
    │   │   ├── cmatrix
    │   │   ├── fzf
    │   │   ├── gws-tui
    │   │   ├── newsboat
    │   │   ├── nyancat
    │   │   ├── pipes
    │   │   ├── tuxedo
    │   │   ├── uv
    │   │   ├── yazi
    │   │   └── zoxide
```

</details>

<details>
<summary><code>msf</code> · media</summary>

```text
msf
├── Host modules
│   ├── nixosModules.x86-base
│   └── profileModules.mediaserver
├── Host packages
│   ├── Apps
│   │   └── tailscale-core
│   ├── Packages
│   │   ├── acl
│   │   ├── attr
│   │   ├── bash-interactive
│   │   ├── bcache-tools
│   │   ├── bind
│   │   ├── bzip2
│   │   ├── coreutils-full
│   │   ├── cpio
│   │   ├── curl
│   │   ├── dbus
│   │   ├── dbus-broker
│   │   ├── dhcpcd
│   │   ├── diffutils
│   │   ├── dosfstools
│   │   ├── e2fsprogs
│   │   ├── findutils
│   │   ├── fontconfig
│   │   ├── fuse
│   │   ├── gawk
│   │   ├── git
│   │   ├── glibc
│   │   ├── glibc-locales
│   │   ├── gnugrep
│   │   ├── gnupg
│   │   ├── gnused
│   │   ├── gnutar
│   │   ├── gzip
│   │   ├── hicolor-icon-theme
│   │   ├── hostname-debian
│   │   ├── iproute2
│   │   ├── iptables
│   │   ├── iputils
│   │   ├── kbd
│   │   ├── kexec-tools
│   │   ├── kmod
│   │   ├── ld-library-path
│   │   ├── less
│   │   ├── libcap
│   │   ├── libressl
│   │   ├── linux-pam
│   │   ├── lvm2
│   │   ├── man-db
│   │   ├── mkpasswd
│   │   ├── nano
│   │   ├── ncurses
│   │   ├── nix
│   │   ├── nix-bash-completions
│   │   ├── nix-info
│   │   ├── nixos-build-vms
│   │   ├── nixos-configuration-reference-manpage
│   │   ├── nixos-enter
│   │   ├── nixos-firewall-tool
│   │   ├── nixos-generate-config
│   │   ├── nixos-help
│   │   ├── nixos-install
│   │   ├── nixos-manual-html
│   │   ├── nixos-option
│   │   ├── nixos-rebuild-ng
│   │   ├── nixos-version
│   │   ├── openresolv
│   │   ├── openssh
│   │   ├── patch
│   │   ├── perl
│   │   ├── procps
│   │   ├── rsync
│   │   ├── shadow
│   │   ├── shared-mime-info
│   │   ├── sound-theme-freedesktop
│   │   ├── stow
│   │   ├── strace
│   │   ├── sudo
│   │   ├── systemd
│   │   ├── tailscale
│   │   ├── texinfo-interactive
│   │   ├── thefuck
│   │   ├── time
│   │   ├── util-linux
│   │   ├── which
│   │   ├── xz
│   │   └── zstd
│   ├── Casks
│   │   └── None
│   ├── Brews
│   │   └── None
└── Users
    ├── media
    │   ├── Profiles
    │   │   └── media
    │   ├── Apps
    │   │   ├── bat
    │   │   ├── newsboat
    │   │   ├── yazi
    │   │   └── zoxide
    │   ├── Packages
    │   │   ├── bat
    │   │   ├── cbonsai
    │   │   ├── cmatrix
    │   │   ├── fzf
    │   │   ├── gws-tui
    │   │   ├── newsboat
    │   │   ├── nyancat
    │   │   ├── pipes
    │   │   ├── tuxedo
    │   │   ├── uv
    │   │   ├── yazi
    │   │   └── zoxide
```

</details>

<details>
<summary><code>steamdeck</code> · deck</summary>

```text
steamdeck
├── Host modules
│   ├── applicationModules.tailscale.gui
│   ├── nixosModules.x86-base
│   └── profileModules.steamdeck
├── Host packages
│   ├── Apps
│   │   ├── tailscale-core
│   │   └── tailscale-gui
│   ├── Packages
│   │   ├── acl
│   │   ├── attr
│   │   ├── bash-interactive
│   │   ├── bcache-tools
│   │   ├── bind
│   │   ├── bzip2
│   │   ├── coreutils-full
│   │   ├── cpio
│   │   ├── curl
│   │   ├── dbus
│   │   ├── dbus-broker
│   │   ├── dhcpcd
│   │   ├── diffutils
│   │   ├── dosfstools
│   │   ├── e2fsprogs
│   │   ├── findutils
│   │   ├── fontconfig
│   │   ├── fuse
│   │   ├── gawk
│   │   ├── git
│   │   ├── glibc
│   │   ├── glibc-locales
│   │   ├── gnugrep
│   │   ├── gnupg
│   │   ├── gnused
│   │   ├── gnutar
│   │   ├── gzip
│   │   ├── hicolor-icon-theme
│   │   ├── hostname-debian
│   │   ├── iproute2
│   │   ├── iptables
│   │   ├── iputils
│   │   ├── kbd
│   │   ├── kexec-tools
│   │   ├── kmod
│   │   ├── ld-library-path
│   │   ├── less
│   │   ├── libcap
│   │   ├── libressl
│   │   ├── linux-pam
│   │   ├── lvm2
│   │   ├── man-db
│   │   ├── mkpasswd
│   │   ├── nano
│   │   ├── ncurses
│   │   ├── nix
│   │   ├── nix-bash-completions
│   │   ├── nix-info
│   │   ├── nixos-build-vms
│   │   ├── nixos-configuration-reference-manpage
│   │   ├── nixos-enter
│   │   ├── nixos-firewall-tool
│   │   ├── nixos-generate-config
│   │   ├── nixos-help
│   │   ├── nixos-install
│   │   ├── nixos-manual-html
│   │   ├── nixos-option
│   │   ├── nixos-rebuild-ng
│   │   ├── nixos-version
│   │   ├── openresolv
│   │   ├── openssh
│   │   ├── patch
│   │   ├── perl
│   │   ├── procps
│   │   ├── rsync
│   │   ├── shadow
│   │   ├── shared-mime-info
│   │   ├── sound-theme-freedesktop
│   │   ├── stow
│   │   ├── strace
│   │   ├── sudo
│   │   ├── systemd
│   │   ├── tailscale
│   │   ├── texinfo-interactive
│   │   ├── thefuck
│   │   ├── time
│   │   ├── trayscale
│   │   ├── util-linux
│   │   ├── which
│   │   ├── xz
│   │   └── zstd
│   ├── Casks
│   │   └── None
│   ├── Brews
│   │   └── None
└── Users
    ├── deck
    │   ├── Profiles
    │   │   └── deck
    │   ├── Apps
    │   │   ├── bat
    │   │   ├── newsboat
    │   │   ├── yazi
    │   │   └── zoxide
    │   ├── Packages
    │   │   ├── bat
    │   │   ├── cbonsai
    │   │   ├── cmatrix
    │   │   ├── fzf
    │   │   ├── gws-tui
    │   │   ├── newsboat
    │   │   ├── nyancat
    │   │   ├── pipes
    │   │   ├── tuxedo
    │   │   ├── uv
    │   │   ├── yazi
    │   │   └── zoxide
```

</details>
<!-- host-tree:end -->
