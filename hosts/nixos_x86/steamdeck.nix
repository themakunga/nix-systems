# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# NixOS host: steamdeck — x86_64 Steam Deck (gaming + portable dev).
{
  self,
  inputs,
  ...
}: let
  inherit (inputs) nixpkgs sops-nix secrets;
in {
  flake.nixosConfigurations.steamdeck = nixpkgs.lib.nixosSystem {
    specialArgs = {
      inherit self inputs;
      hostName = "steamdeck";
    };

    modules =
      [
        sops-nix.nixosModules.sops
      ]
      ++ [
        self.nixosModules.x86-base
        self.applicationModules.tailscale.gui
        self.profileModules.steamdeck
      ]
      ++ [{my.primaryProfile = "deck";}]
      ++ [
        {
          my = {
            hostSecrets.file = "${secrets.outPath}/hosts/steamdeck.yaml";
            base-machine = {
              enable = true;
              bootMode = "uefi";
              rootDevice = "/dev/nvme0u1p2";
            };
            apps.tailscale-gui.enable = true;
          };
        }
      ];
  };
}
