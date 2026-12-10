# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.applicationModules.claude-code = {
    key = toString ./claude-code.nix;
    imports = [
      self.applicationModules.ai-runtime
      (self.lib.mkAppModule "claude-code" "Claude Code" {
        meta = {pkgs, ...}: {
          level = "system";
          packages = [pkgs.claude-code];
        };
        sysConfig.my.claudeHooks.enable = true;
      })
    ];
  };
}
