# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: let
  inherit (self.lib) mkAppModule;
in {
  flake.darwinModules.bruno = mkAppModule "bruno" "Bruno API client" {
    meta = {
      level = "system";
      casks = ["bruno"];
    };
  };

  flake.nixosModules.bruno = mkAppModule "bruno" "Bruno API client" {
    meta = {pkgs, ...}: {
      level = "system";
      packages = [pkgs.bruno];
    };
  };
}
