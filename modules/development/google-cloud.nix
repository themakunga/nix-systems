# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# =========================================================
{self, ...}: let
  inherit (self.lib) mkAppModule;
in {
  flake.applicationModules.google-cloud = {
    gcloud = mkAppModule "gcloud" "Enable Google Cloud SDK" {
      meta = {
        config,
        pkgs,
        ...
      }: let
        gcp = config.my.development.gcp or {};
        sdk = pkgs.google-cloud-sdk;
      in {
        level = "system";
        packages = [
          (
            if (gcp.enable or false) && gcp.enableGkePlugin
            then sdk.withExtraComponents [sdk.components.gke-gcloud-auth-plugin]
            else sdk
          )
        ];
      };
    };
  };
}
