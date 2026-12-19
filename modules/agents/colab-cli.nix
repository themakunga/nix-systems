# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.applicationModules.colab-cli = self.lib.mkAppModule "colab-cli" "Google Colab command-line interface" {
    meta = {
      level = "system";
      brews = ["google-colab-cli"];
    };
  };
}
