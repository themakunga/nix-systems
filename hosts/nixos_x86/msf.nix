# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# NixOS host: msf — x86_64 media server.
{
  self,
  inputs,
  ...
}: let
  inherit (inputs) nixpkgs sops-nix secrets;
in {
  flake.nixosConfigurations.msf = nixpkgs.lib.nixosSystem {
    specialArgs = {
      inherit self inputs;
      hostName = "msf";
    };

    modules =
      [
        sops-nix.nixosModules.sops
      ]
      ++ [
        self.nixosModules.x86-base
        self.profileModules.mediaserver
      ]
      ++ [{my.primaryProfile = "media";}]
      ++ [
        {
          my = {
            hostSecrets.file = "${secrets.outPath}/hosts/msf.yaml";
            base-machine = {
              enable = true;
              bootMode = "uefi";
              rootDevice = "/dev/nvme0u1p2";
            };
          };
        }
      ];
  };
}
