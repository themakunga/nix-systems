# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# NixOS host: black-mesa — Raspberry Pi Zero 2W running Pi-hole and KVM.
{
  self,
  inputs,
  ...
}: let
  inherit
    (inputs)
    nixpkgs
    nixos-hardware
    sops-nix
    disko
    secrets
    ;
in {
  flake.nixosConfigurations.black-mesa = nixpkgs.lib.nixosSystem {
    specialArgs = {
      inherit self inputs;
      hostName = "black-mesa";
    };

    modules =
      [
        nixos-hardware.nixosModules.raspberry-pi-3
        disko.nixosModules.disko
        sops-nix.nixosModules.sops
      ]
      ++ [
        self.rpiModules.base
        self.rpiModules.sd-zero2w
        self.rpiModules.performance
        self.applicationModules.pihole
        self.applicationModules.tailscale.core
        self.applicationModules.tofu-dns
        self.applicationModules.kvm
        self.commonModules.dotfiles
        self.commonModules.agent-wiki
        self.commonModules.claude-hooks
        self.commonModules.apps
        self.commonModules.settings
        self.commonModules.host-secrets
        self.commonModules.userProfiles
        self.commonModules.git-identity
        self.commonModules.sops-gpg
        self.nixosModules.keyboard
        self.nixosModules.base-machine
        self.nixosModules.wifi
        self.profileModules.terminal-tools
        self.profileModules.pihole
      ]
      ++ [{my.primaryProfile = "nicolas-pihole";}]
      ++ [
        {
          zramSwap = {
            enable = true;
            memoryPercent = 100;
          };
        }

        {
          my = {
            dotfiles.enable = true;
            hostSecrets.file = "${secrets.outPath}/hosts/black-mesa.yaml";

            pihole.enable = true;
            tofu-dns.enable = true;
            apps.tailscale-core.enable = true;
            base-machine = {
              enable = true;
              bootMode = "rpi";
            };
            kvm = {
              enable = true;
              device = "/dev/video0";
              port = 8081;
              resolution = "1920x1080";
            };
          };
        }
      ];
  };
}
