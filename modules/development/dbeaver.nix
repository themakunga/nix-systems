# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: let
  inherit (self.lib) mkAppModule;
in {
  flake.darwinModules.dbeaver = mkAppModule "dbeaver" "DBeaver database client" {
    meta = {
      level = "system";
      casks = ["dbeaver-community"];
    };
  };

  flake.nixosModules.dbeaver = mkAppModule "dbeaver" "DBeaver database client" {
    meta = {pkgs, ...}: {
      level = "system";
      packages = [pkgs.dbeaver-bin];
    };
  };
}
