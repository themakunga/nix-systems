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
        overlays = prev.lib.optionals prev.stdenv.hostPlatform.isDarwin [
          (_: unstablePrev: {
            # Keep GSL tests enabled while Clang flags missing lifetime annotations.
            microsoft-gsl = unstablePrev.microsoft-gsl.overrideAttrs (old: {
              env =
                old.env
                // {
                  NIX_CFLAGS_COMPILE = old.env.NIX_CFLAGS_COMPILE + " -Wno-error=lifetime-safety-intra-tu-suggestions -Wno-error=lifetime-safety-intra-tu-constructor-suggestions";
                };
            });

            # Preserve GEOS envelope guards around NaN comparisons on Darwin.
            geos = unstablePrev.geos.overrideAttrs (old: {
              env =
                (old.env or {})
                // {
                  NIX_CFLAGS_COMPILE = (old.env.NIX_CFLAGS_COMPILE or "") + " -ffp-exception-behavior=strict";
                };
            });

            pythonPackagesExtensions =
              unstablePrev.pythonPackagesExtensions
              ++ [
                (_: pythonPrev: {
                  fakeredis = pythonPrev.fakeredis.overridePythonAttrs (old: {
                    patches = (old.patches or []) ++ [./packages/fakeredis/darwin-tests.patch];
                  });
                })
              ];
          })
        ];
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
