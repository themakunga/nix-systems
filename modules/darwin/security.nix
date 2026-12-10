# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# === DOCUMENTATION ===
# File: security.nix
# Path: ./modules/darwin/security.nix
# Description: Módulo de configuración para la infraestructura.
# =====================
{
  flake.darwinModules.security = {
    security.pam.services = {
      sudo_local = {
        touchIdAuth = true;
      };
    };
  };
}
