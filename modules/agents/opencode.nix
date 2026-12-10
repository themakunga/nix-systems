# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.applicationModules.opencode = {
    key = toString ./opencode.nix;
    imports = [
      self.applicationModules.ai-runtime
      (self.lib.mkAppModule "opencode" "OpenCode" {
        meta = {pkgs, ...}: {
          level = "system";
          packages = [pkgs.unstable.opencode];
        };
      })
    ];
  };
}
