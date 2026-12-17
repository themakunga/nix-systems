# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
let
  f = builtins.getFlake (toString ../..);
  inherit (f.darwinConfigurations.kanagawa) pkgs;
  inherit (pkgs) lib;
  names = ["codex" "claude-code" "opencode" "gemini-cli" "llama"];
  evaluate = enabled: service: darwin:
    (lib.evalModules {
      modules = [
        f.commonModules.apps
        f.applicationModules.ai
        {
          options =
            {
              environment = {
                systemPackages = lib.mkOption {
                  type = lib.types.listOf lib.types.package;
                  default = [];
                };
                interactiveShellInit = lib.mkOption {
                  type = lib.types.lines;
                  default = "";
                };
                variables = lib.mkOption {
                  type = lib.types.attrsOf lib.types.str;
                  default = {};
                };
              };
              system.activationScripts = lib.mkOption {
                type = lib.types.attrs;
                default = {};
              };
              my = {
                agentWiki = {
                  enable = lib.mkEnableOption "test vault";
                  additionalUsers = lib.mkOption {default = [];};
                  githubTokenFile = lib.mkOption {default = null;};
                };
                claudeHooks.enable = lib.mkEnableOption "test hooks";
                dotfiles = {
                  repository = lib.mkOption {default = "https://github.com/themakunga/public-dotfiles.git";};
                  enable = lib.mkEnableOption "test dotfiles";
                  user = lib.mkOption {default = "test";};
                  home = lib.mkOption {default = "/tmp/ai-test";};
                  path = lib.mkOption {default = "/tmp/ai-test/.public-dotfiles";};
                  packages = lib.mkOption {
                    type = lib.types.listOf lib.types.attrs;
                    default = [];
                  };
                };
              };
            }
            // (
              if darwin
              then {
                launchd.user = {
                  agents = lib.mkOption {
                    type = lib.types.attrs;
                    default = {};
                  };
                  envVariables = lib.mkOption {
                    type = lib.types.attrsOf lib.types.str;
                    default = {};
                  };
                };
              }
              else {
                systemd.user.services = lib.mkOption {
                  type = lib.types.attrs;
                  default = {};
                };
              }
            );
          config = {
            _module.args.pkgs = pkgs;
            my.apps =
              (lib.genAttrs names (name: {
                enable = builtins.elem name enabled;
              }))
              // {
                opencode = {
                  enable = builtins.elem "opencode" enabled;
                  disableFreeModels = true;
                };
                llama = {
                  enable = builtins.elem "llama" enabled;
                  server.enable = service;
                  profile =
                    if service
                    then "qwen27b"
                    else null;
                  port = 8181;
                  maxModels = 2;
                  extraArgs = ["--cache-type-k" "q8_0"];
                };
              };
          };
        }
      ];
    }).config;
  only = name: let
    c = evaluate [name] false true;
    packages = map (p: p.pname or p.name) c.environment.systemPackages;
  in
    assert builtins.all (other: c.my.apps.${other}.enable == (other == name)) names;
    assert builtins.all (other: other == name || !(builtins.elem other packages)) names;
    assert c.my.agentWiki.enable == (name != "llama");
    assert c.my.claudeHooks.enable == (name == "claude-code");
    assert (c.environment.variables.OPENCODE_DISABLE_FREE_MODELS or null)
    == (
      if name == "opencode"
      then "1"
      else null
    );
    assert c.launchd.user.envVariables == c.environment.variables;
    assert c.launchd.user.agents == {}; true;
  disabled = evaluate [] false true;
  mac = evaluate ["llama"] true true;
  linux = evaluate ["llama" "opencode"] true false;
  args = mac.launchd.user.agents.llama-router.serviceConfig.ProgramArguments;
  preset = "/tmp/ai-test/.public-dotfiles/local-ai-qwen27b/.config/ai/host/models.ini";
in
  assert disabled.environment.systemPackages == [];
  assert disabled.my.dotfiles.packages == [];
  assert builtins.all only names;
  assert builtins.elem "8181" args && builtins.elem "2" args && builtins.elem "q8_0" args;
  assert builtins.elem preset args;
  assert map (p: p.name) mac.my.dotfiles.packages == ["local-ai" "local-ai-qwen27b"];
  assert map (p: p.name) linux.my.dotfiles.packages == ["local-ai" "local-ai-qwen27b"];
  assert linux.environment.variables.OPENCODE_DISABLE_FREE_MODELS == "1";
  assert builtins.match ".*ai-server.*8181.*--models-preset.*local-ai-qwen27b.*" linux.systemd.user.services.llama-router.serviceConfig.ExecStart != null; {
    independentSwitches = true;
    configurableRouterOnDarwinAndLinux = true;
  }
