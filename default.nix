# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# === DOCUMENTATION ===
# File: default.nix
# Path: ./default.nix
# Description: Expose pinned unstable packages through pkgs.unstable.
# =====================
{inputs, ...}: {
  flake.overlays = {
    unstable = _final: prev: {
      unstable = import inputs.nixpkgs-unstable {
        inherit (prev.stdenv.hostPlatform) system;
        config.allowUnfree = true;
      };
    };
  };

  perSystem = {system, ...}: {
    _module.args.pkgs = import inputs.nixpkgs {
      inherit system;
      config = {
        allowUnfree = true;
        problems.handlers.pynput.broken = "ignore";
      };
      overlays = [inputs.self.overlays.unstable];
    };
  };
}
