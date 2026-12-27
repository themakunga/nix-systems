# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Host: aperture-science (RPi 5 AI Node)
# =========================================================
{
  self,
  inputs,
  ...
}: let
  inherit
    (inputs)
    nixpkgs
    disko
    sops-nix
    nixos-hardware
    ;
in {
  flake.nixosConfigurations.aperture-science = nixpkgs.lib.nixosSystem {
    specialArgs = {
      inherit self inputs;
      hostName = "aperture-science";
    };

    modules =
      [
        nixos-hardware.nixosModules.raspberry-pi-5
        disko.nixosModules.disko
        sops-nix.nixosModules.sops
      ]
      ++ [
        self.rpiModules.base
        self.applicationModules.handy
        self.applicationModules.tailscale.core
        self.applicationModules.terminal-zsh
        self.applicationModules.neovim
        self.applicationModules.github-cli
        self.applicationModules.ai
        self.applicationModules.ub-mode
        self.applicationModules.remote-touchpad
        self.commonModules.dotfiles
        self.commonModules.agent-wiki
        self.commonModules.claude-hooks
        self.commonModules.apps
        self.commonModules.host-secrets
        self.commonModules.settings
        self.commonModules.userProfiles
        self.commonModules.wallpaper
        self.commonModules.weather
        self.commonModules.shared-plain
        self.nixosModules.base-machine
        self.nixosModules.nix-anywhere
        self.nixosModules.hyprland-desktop
        self.nixosModules.firefox
        self.nixosModules.wezterm
        self.nixosModules.wifi
        self.profileModules.nicolas
        self.profileModules.terminal-tools
        self.profileModules.aws-credentials
        self.rpiModules.disko-nvme
        self.rpiModules.hardware-rpi5
        self.rpiModules.performance
      ]
      ++ [{my.primaryProfile = "nicolas";}]
      ++ [
        ({
          pkgs,
          lib,
          config,
          ...
        }: {
          # Declaramos primaryUser localmente para satisfacer al módulo nix-anywhere
          options.my.primaryUser.username = lib.mkOption {
            type = lib.types.str;
            default = "nicolas";
          };

          config = {
            nix.settings = {
              extra-substituters = ["https://themakunga.cachix.org"];
              extra-trusted-public-keys = ["themakunga.cachix.org-1:6G4uSeEclXBILBnmlbDsTAapL2vE0ndx4laL02AzzR0="];
            };

            my = {
              primaryUser.username = "nicolas";
              dotfiles = {
                enable = true;
                user = "nicolas";
                home = "/home/nicolas";
                packages = [
                  {
                    name = "hypr";
                    isConfig = true;
                  } # ~/.config/hypr/ — Hyprland TokyoNight Storm
                  {name = "bash";} # ~/.bashrc — oh-my-posh + fastfetch + aliases
                  {
                    name = "fastfetch";
                    isConfig = true;
                  } # ~/.config/fastfetch/ — logo Aperture
                  {
                    name = "ohmyposh";
                    isConfig = true;
                  } # ~/.config/ohmyposh/config.yaml
                  {
                    name = "wofi";
                    isConfig = true;
                  } # ~/.config/wofi/
                  {
                    name = "waybar";
                    isConfig = true;
                  } # ~/.config/waybar/
                  {name = "wezterm";} # ~/.wezterm.lua
                  {name = "git";} # ~/.gitconfig
                  {
                    name = "btop";
                    isConfig = true;
                  }
                  {name = "tmux";} # ~/.tmux.conf
                  {
                    name = "nvim";
                    isConfig = true;
                  } # ~/.config/nvim/
                  {
                    name = "bat";
                    isConfig = true;
                  } # ~/.config/bat/
                  {
                    name = "yazi";
                    isConfig = true;
                  } # ~/.config/yazi/
                  {name = "zoxide";} # ~/.config/zoxide/
                ];
              };
              wallpaper = {
                enable = true;
                user = "nicolas";
                path = "${self}/assets/wp/aperture-science.jpg";
                fileName = "aperture-science.jpg";
              };
              weather = {
                enable = true;
                location = "Quebrada de Macul, Chile";
                units = "c";
                forecast = ["d" "w"];
              };
              nix-anywhere.enable = true;
              packages = with pkgs; [rclone btop htop glab ffmpeg mpv vim tdf kdePackages.dolphin hyprpaper obsidian];
              agentWiki = {
                githubTokenFile = config.sops.secrets."applications/gh/token".path;
              };
              claudeHooks.enable = lib.mkForce false;
              userProfiles.nicolas.shell = lib.mkForce pkgs.zsh;

              base-machine = {
                enable = true;
                bootMode = "rpi";
              };

              apps = {
                terminal-zsh.enable = true;
                tailscale-core.enable = true;
                handy.enable = true;
                firefox.enable = true;
                wechat.enable = true;
                github-cli.enable = true;
                opencode.enable = true;
                ub-mode.enable = true;
                remote-touchpad.enable = true; # iPad como teclado/touchpad — solo en aperture-science
                wezterm.enable = true; # Terminal principal con config TokyoNight Storm
                neovim.enable = true; # Editor con LSP, treesitter, toolchain completo
              };

              # Start the Nicolas desktop automatically on the local display.
              hyprland-desktop = {
                enable = true;
                user = "nicolas";
                # Los dotfiles (paquete "hypr") proveen ~/.config/hypr/hyprland.conf
                # vía stow. El módulo gestiona waybar y foot, pero NO hyprland.conf.
                manageConfig = false;
                multiUser = false;
                vnc = {
                  enable = true;
                  # Escucha en todas las interfaces: accesible desde red local y Tailscale.
                  address = "0.0.0.0";
                  port = 5900;
                };
              };

              # SSH keys declaradas directamente — independiente de public_keys.json
              # Asignadas a root (solo llave, PermitRootLogin = prohibit-password)
              # and Nicolas for key-based administration.
              authorizedKeys = {
                enable = true;
                assignTo = ["root" "nicolas"];
                keys = [
                  "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHjzdPBqDPXdyApkurnNyFKUQFIw+4/jX68e4nZzvUu3 nmartinezv@icloud.com"
                  "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFfrS5Ps9OxiIKgMJo718RbJ7Lwaijwt3g0lEBb8mhCt nicolas@Nicolass-MacBook-Pro.local"
                  "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE2r+riw/cQSooaLGrva8+2r6MHfji8WFyntj5ftvTiR work@outer-heaven.local"
                  "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINxEzgi1BeML32LyZA4EkIfxJrd44QetW6k5iqibsXzJ admin@aperture-sciece.local"
                ];
              };
            };

            environment.systemPackages = with pkgs; [
              # ── Lanzador Wayland ────────────────────────────────────────────
              wofi # launcher Wayland (reemplaza rofi) — config en ~/.config/wofi/

              # ── Lenguajes y runtimes de desarrollo ─────────────────────────
              python3 # Python 3.x — scripting, agentes, automatización
              nodejs_22 # Node.js 22 LTS — tooling JS/TS
              go # Go — servicios, CLIs, infraestructura
              terraform # Terraform — IaC para homelab
              cachix # Nix binary cache CLI — push builds a themakunga.cachix.org
            ];

            system.activationScripts.accountPasswordAge = {
              deps = ["users"];
              text = ''
                for account in nicolas root; do
                  if [ "$(${pkgs.getent}/bin/getent shadow "$account" | ${pkgs.coreutils}/bin/cut -d: -f3)" = 0 ]; then
                    ${pkgs.shadow}/bin/chage -d "$(${pkgs.coreutils}/bin/date +%F)" -M -1 -I -1 "$account"
                  fi
                done
              '';
            };

            users = {
              mutableUsers = false;
              users = {
                nicolas.extraGroups = ["uinput"];
                root.hashedPasswordFile = config.sops.secrets."aperture-root-password".path;
              };
            };
            sops.secrets = {
              "nicolas-password" = {
                sopsFile = lib.mkForce "${inputs.secrets.outPath}/hosts/aperture-science.yaml";
                key = lib.mkForce "passwords/nicolas/hashed";
              };
              "applications/gh/token" = {
                sopsFile = "${inputs.secrets.outPath}/shared-conf/aperture/gh-token";
                format = "binary";
                owner = "nicolas";
                mode = "0400";
              };
              "aperture-root-password" = {
                sopsFile = "${inputs.secrets.outPath}/hosts/aperture-science.yaml";
                key = "passwords/root/hashed";
                neededForUsers = true;
              };
            };

            services = {
              # mDNS: Avahi permite resolver aperture-science.local en la red local.
              avahi = {
                enable = true;
                nssmdns4 = true; # resolución .local vía NSS
                publish = {
                  enable = true;
                  addresses = true; # anuncia IP en la red
                  domain = true;
                };
              };

              tailscale.extraUpFlags = ["--accept-dns=false"];
            };

            networking = {
              # DNS: deshabilitar accept-dns de Tailscale para usar resolvers del sistema.
              # El resolver de Tailscale (100.102.172.33) no responde a queries públicas.
              # Con accept-dns=false, resolvconf usa 1.1.1.1 + 8.8.8.8 + gateway local.
              nameservers = ["1.1.1.1" "8.8.8.8"];
              # IP estática en end0 — evita que DHCP cambie la IP y permite usar
              # aperture-science.local o la IP fija (192.168.5.85) desde el iPad/Mac.
              interfaces.end0 = {
                useDHCP = false;
                ipv4.addresses = [
                  {
                    address = "192.168.5.85";
                    prefixLength = 22;
                  }
                ];
              };
              defaultGateway = "192.168.4.1";
            };
            # wheel sin contraseña — necesario para nixos-rebuild remoto
            security.sudo.wheelNeedsPassword = false;

            # SSH sin sesión logind: evita que pam_systemd bloquee auth SSH
            # cuando D-Bus está ocupado (ej: greetd/Hyprland en crash loop).
            # Sin esto, cada conexión SSH espera que logind registre la sesión
            # vía D-Bus → timeout → SSH inaccesible aunque el sistema esté vivo.
            security.pam.services.sshd.startSession = lib.mkForce false;
          };
        })
      ];
  };
}
