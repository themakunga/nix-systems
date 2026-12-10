# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{
  flake.overlays.gws-tui = final: _: {
    gws-tui = final.callPackage ../packages/gws-tui/package.nix {};
  };
}
