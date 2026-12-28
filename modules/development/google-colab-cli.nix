# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.applicationModules.google-colab-cli = self.lib.mkAppModule "google-colab-cli" "Google Colab CLI" {
    meta = {
      level = "system";
      brews = ["google-colab-cli"];
    };
  };
}
