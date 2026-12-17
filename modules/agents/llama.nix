# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.applicationModules.llama = {
    lib,
    pkgs,
    ...
  }: {
    key = toString ./llama.nix;
    imports = [
      self.applicationModules.ai-runtime
      (self.lib.mkAppModule "llama" "llama.cpp" {
        meta = {config, ...}: {
          level = "system";
          packages = [config.my.apps.llama.package];
        };
      })
    ];
    options.my.apps = lib.mkOption {
      type = lib.types.attrsOf (lib.types.submodule {
        options = {
          package = lib.mkOption {
            type = lib.types.package;
            default = pkgs.unstable.llama-cpp;
            description = "llama.cpp package.";
          };
          server.enable = lib.mkEnableOption "the local llama.cpp router service";
          profile = lib.mkOption {
            type = lib.types.nullOr (lib.types.enum ["qwen27b"]);
            default = null;
            description = "Select a public local AI profile for llama.cpp and OpenCode. Null uses the default presets.";
          };
          host = lib.mkOption {
            type = lib.types.str;
            default = "127.0.0.1";
            description = "Router bind address.";
          };
          port = lib.mkOption {
            type = lib.types.port;
            default = 8080;
            description = "Router port; keep public-dotfiles clients in sync.";
          };
          maxModels = lib.mkOption {
            type = lib.types.ints.positive;
            default = 1;
            description = "Maximum simultaneously loaded models.";
          };
          extraArgs = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            default = [];
            description = "Additional llama-server arguments. Model presets live in public-dotfiles.";
          };
        };
      });
    };
  };
}
