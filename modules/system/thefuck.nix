# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
_: {
  flake.commonModules.thefuck = {pkgs, ...}: let
    thefuck = import ../../packages/thefuck/package.nix {inherit pkgs;};
  in {
    environment.systemPackages = [thefuck];
    environment.interactiveShellInit = ''
      if [ -n "''${ZSH_VERSION-}" ]; then
        eval "$(TF_SHELL=zsh ${thefuck}/bin/thefuck --alias)"
      elif [ -n "''${BASH_VERSION-}" ]; then
        eval "$(TF_SHELL=bash ${thefuck}/bin/thefuck --alias)"
      fi
    '';
  };
}
