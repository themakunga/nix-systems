# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# NixOS host: valve — Raspberry Pi 5 general-purpose server.
{
  self,
  inputs,
  ...
}: let
  inherit
    (inputs)
    nixpkgs
    nixos-hardware
    ;
in {
  flake.nixosConfigurations.valve = nixpkgs.lib.nixosSystem {
    specialArgs = {
      inherit self inputs;
      hostName = "valve";
    };

    modules =
      [
        nixos-hardware.nixosModules.raspberry-pi-5
      ]
      ++ [
        self.rpiModules.base
        self.rpiModules.sd-pi5
        self.commonModules.apps
        self.commonModules.dotfiles
        self.commonModules.agent-wiki
        self.commonModules.claude-hooks
        self.commonModules.settings
        self.profileModules.root
        self.profileModules.terminal-tools
      ]
      ++ [{my.primaryProfile = "root";}]
      ++ [
        ({lib, ...}: {
          networking.hostName = "valve";

          services.openssh.settings.PermitRootLogin = "yes";

          my = {
            dotfiles = {
              user = "root";
              home = "/root";
            };
            authorizedKeys = {
              enable = true;
              assignTo = ["root"];
            };
          };

          systemd.services.NetworkManager-wait-online.enable = lib.mkForce false;
        })
      ];
  };
}
