# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: let
  inherit (self.lib) mkAppModule;
  wezterm = meta:
    mkAppModule "wezterm" "WezTerm terminal emulator" {
      inherit meta;
      sysConfig.my.dotfiles.packages = [{name = "wezterm";}];
    };
in {
  flake = {
    darwinModules.wezterm = wezterm {
      level = "system";
      casks = ["wezterm"];
    };

    nixosModules.wezterm = wezterm ({pkgs, ...}: {
      level = "system";
      packages = [pkgs.wezterm];
    });

    applicationModules.wezterm = wezterm ({pkgs, ...}:
      {
        level = "system";
      }
      // (
        if pkgs.stdenv.hostPlatform.isDarwin
        then {casks = ["wezterm"];}
        else {packages = [pkgs.wezterm];}
      ));
  };
}
