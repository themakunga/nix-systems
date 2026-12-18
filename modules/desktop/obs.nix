# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.applicationModules.obs = self.lib.mkAppModule "obs" "OBS Studio" {
    meta.casks = ["obs"];
  };
}
