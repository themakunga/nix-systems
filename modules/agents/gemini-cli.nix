# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.applicationModules.gemini-cli = {lib, ...}: {
    key = toString ./gemini-cli.nix;
    imports = [
      self.applicationModules.ai-runtime
      (self.lib.mkAppModule "gemini-cli" "Gemini CLI" {
        meta = {pkgs, ...}: {
          level = "system";
          packages = [pkgs.gemini-cli];
        };
        sysConfig = {
          config,
          lib,
          ...
        }: let
          apiKeyFile = config.my.apps.gemini-cli.apiKeyFile;
        in
          lib.mkIf (apiKeyFile != null) {
            environment.interactiveShellInit = ''
              if [ -r ${lib.escapeShellArg apiKeyFile} ]; then
                export GEMINI_API_KEY="$(cat ${lib.escapeShellArg apiKeyFile})"
              fi
            '';
          };
      })
    ];
    options.my.apps = lib.mkOption {
      type = lib.types.attrsOf (lib.types.submodule {
        options = {
          apiKeyFile = lib.mkOption {
            type = lib.types.nullOr lib.types.str;
            default = null;
            description = "Private runtime API-key file for Gemini CLI; never a Nix store secret.";
          };
        };
      });
    };
  };
}
