# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
let
  flake = builtins.getFlake (toString ./.);
in
  flake.devShells.${builtins.currentSystem}.default
