# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# =========================================================
# Archivo de Configuración de NixOS / Nix-Darwin
# Repositorio: TheMakunga Infrastructure
# Módulo: developmentModules.gcp
# =========================================================
{self, ...}: {
  flake.developmentModules.gcp = {
    config,
    lib,
    ...
  }: let
    inherit (lib) mkEnableOption mkOption types mkIf;
    cfg = config.my.development.gcp;
  in {
    imports = [self.applicationModules.google-cloud.gcloud];
    options.my.development.gcp = {
      enable = mkEnableOption "Google Cloud development toolkit (gcloud, GKE plugins)";

      enableGkePlugin = mkOption {
        type = types.bool;
        default = true;
        description = "Instalar plugin de autenticación para Google Kubernetes Engine (Requerido en GKE moderno)";
      };

      useDotfiles = mkOption {
        type = types.bool;
        default = false;
      };
      useSecrets = mkOption {
        type = types.bool;
        default = false;
      };
    };

    config = mkIf cfg.enable {
      my.apps.gcloud.enable = true;
      environment = {
        interactiveShellInit = mkIf cfg.useSecrets ''
          if [ -f "${config.sops.secrets."development/gcp/env".path}" ]; then
            source "${config.sops.secrets."development/gcp/env".path}"
          fi
        '';
      };

      # Configuración Pública (Dotfiles vía Stow)
      my.dotfiles.packages = mkIf cfg.useDotfiles [
        {
          name = "gcp";
          isConfig = true; # Para enlazar en ~/.config/gcloud
        }
      ];

      # Configuración Sensible (SOPS)
      sops.secrets."development/gcp/env" = mkIf cfg.useSecrets {};
    };
  };
}
