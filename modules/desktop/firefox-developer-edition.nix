# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.darwinModules.firefox-developer-edition = self.lib.mkAppModule "firefox-developer-edition" "Firefox Developer Edition" {
    meta.casks = ["firefox@developer-edition"];
  };
}
