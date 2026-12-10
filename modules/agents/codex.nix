# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.applicationModules.codex = {
    key = toString ./codex.nix;
    imports = [
      self.applicationModules.ai-runtime
      (self.lib.mkAppModule "codex" "Codex CLI" {
        meta = {pkgs, ...}: {
          level = "system";
          packages = [pkgs.unstable.codex];
        };
      })
    ];
  };
}
