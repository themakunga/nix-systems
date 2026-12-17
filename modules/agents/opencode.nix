# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.applicationModules.opencode = {lib, ...}: {
    key = toString ./opencode.nix;
    imports = [
      self.applicationModules.ai-runtime
      (self.lib.mkAppModule "opencode" "OpenCode" {
        meta = {pkgs, ...}: {
          level = "system";
          packages = [pkgs.unstable.opencode];
        };
        sysConfig = {
          config,
          options,
          ...
        }: let
          variables.OPENCODE_DISABLE_FREE_MODELS = "1";
        in
          lib.mkIf config.my.apps.opencode.disableFreeModels (
            {environment.variables = variables;}
            // lib.optionalAttrs (options ? launchd) {launchd.user.envVariables = variables;}
          );
      })
    ];
    options.my.apps = lib.mkOption {
      type = lib.types.attrsOf (lib.types.submodule {
        options.disableFreeModels = lib.mkEnableOption "hiding free OpenCode models and excluding them from automatic routing";
      });
    };
  };
}
