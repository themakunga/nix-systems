# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# === DOCUMENTATION ===
# File: finder.nix
# Path: ./modules/darwin/finder.nix
# Description: Módulo de configuración para la infraestructura.
# =====================
{
  flake.darwinModules.finder = {
    system.defaults.finder = {
      FXPreferredViewStyle = "clmv";
      AppleShowAllExtensions = true;
      _FXShowPosixPathInTitle = true;
    };
  };
}
