# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: let
  inherit (self.lib) mkAppModule;
in {
  flake.darwinModules.firefox = mkAppModule "firefox" "Firefox web browser" {
    meta.casks = ["firefox"];
  };

  flake.nixosModules.firefox = mkAppModule "firefox" "Firefox web browser" {
    meta = {pkgs, ...}: {
      level = "user";
      packages = [pkgs.firefox];
    };
  };
}
