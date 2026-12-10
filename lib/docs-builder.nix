# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# === DOCUMENTATION ===
# File: docs.nix
# Path: ./lib/docs-builder.nix
# Description: Módulo de configuración para la infraestructura.
# =====================
{
  flake.lib.docsBuilder = pkgs: modulesToDocument: let
    dummyOS = {
      config._module.check = false;
    };

    eval = pkgs.lib.evalModules {
      modules = modulesToDocument ++ [dummyOS];
      specialArgs = {
        inherit pkgs;
      };
    };

    optionsDoc = pkgs.nixosOptionsDoc {
      inherit (eval) options;
      warningsAreErrors = false;
    };
  in
    pkgs.runCommand "generate-flake-docs" {} ''
      cp ${optionsDoc.optionsCommonMark} $out
    '';
}
