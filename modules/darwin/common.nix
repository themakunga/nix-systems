# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.darwinModules.extras.imports = with self.darwinModules; [
    pinentry
    nix-maintenance
    desktop-defaults
  ];
}
