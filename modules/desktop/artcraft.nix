# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.applicationModules.artcraft = self.lib.mkAppModule "artcraft" "ArtCraft creative applications" {
    meta.casks = ["photocraft" "soundcraft" "lightcraft"];
  };
}
