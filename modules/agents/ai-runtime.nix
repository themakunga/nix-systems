# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.applicationModules.ai-runtime = {
    config,
    lib,
    options,
    pkgs,
    ...
  }: let
    apps = config.my.apps;
    llama = apps.llama or {};
    llamaEnabled = llama.enable or false;
    profilePackage =
      if (llama.profile or null) == null
      then null
      else "local-ai-${llama.profile}";
    coding = builtins.any (name: apps.${name}.enable or false) ["codex" "claude-code" "opencode" "gemini-cli"];
    opencodeEnabled = apps.opencode.enable or false;
    local = llamaEnabled || opencodeEnabled;
    user = config.my.dotfiles.user;
    home =
      if config.my.dotfiles.home != null
      then config.my.dotfiles.home
      else
        (
          if pkgs.stdenv.isDarwin
          then "/Users/${user}"
          else "/home/${user}"
        );
    tools = with pkgs;
      [jq curl coreutils gnugrep bash python3]
      ++ lib.optionals llamaEnabled [llama.package unstable.stable-diffusion-cpp unstable.whisper-cpp ffmpeg]
      ++ lib.optional opencodeEnabled unstable.opencode;
    commands = ["ai" "ai-route" "ai-model" "ai-server" "ai-image" "ai-vision" "ai-transcribe" "ai-speak" "ai-embed"];
    wrappers =
      map (name:
        pkgs.writeShellApplication {
          inherit name;
          runtimeInputs = tools;
          text = ''
            script="$HOME/.local/bin/${name}"
            if [ ! -f "$script" ]; then
              echo "Missing local-ai dotfiles: $script" >&2
              exit 1
            fi
            exec bash "$script" "$@"
          '';
        })
      commands
      ++ lib.optional (opencodeEnabled && pkgs.stdenv.isDarwin && config.sops.secrets ? "applications/openai/api-key") (pkgs.writeShellApplication {
        name = "opencode";
        runtimeInputs = [pkgs.coreutils pkgs.unstable.opencode];
        text = ''
          secret="${config.sops.secrets."applications/openai/api-key".path}"
          if [ -r "$secret" ]; then
            OPENAI_API_KEY="$(cat "$secret")"
            export OPENAI_API_KEY
          fi
          exec ${pkgs.unstable.opencode}/bin/opencode "$@"
        '';
      });
    serverArgs =
      [
        "${pkgs.bash}/bin/bash"
        "${home}/.local/bin/ai-server"
        "--host"
        llama.host
        "--port"
        (toString llama.port)
        "--models-max"
        (toString llama.maxModels)
      ]
      # launchd starts before Stow on Darwin.
      ++ lib.optionals (profilePackage != null) [
        "--models-preset"
        "${config.my.dotfiles.path}/${profilePackage}/.config/ai/host/models.ini"
      ]
      ++ llama.extraArgs;
  in {
    imports = [self.applicationModules.agent-workspace];
    key = toString ./ai-runtime.nix;
    config = lib.mkMerge [
      (lib.mkIf coding {
        my.agentWiki.enable = true;
      })
      (lib.mkIf (coding || local) {
        my.dotfiles = {
          enable = true;
          packages =
            [
              {
                name = "local-ai";
                isConfig = false;
              }
            ]
            ++ lib.optional (llamaEnabled && profilePackage != null) {
              name = profilePackage;
              isConfig = false;
            };
        };
      })
      (lib.mkIf local {
        environment.systemPackages = wrappers;
      })
      (lib.mkIf (llamaEnabled && llama.server.enable) (
        if options ? launchd
        then {
          launchd.user.agents.llama-router.serviceConfig = {
            Label = "local.llama-router";
            ProgramArguments = serverArgs;
            EnvironmentVariables = {
              HOME = home;
              PATH = lib.makeBinPath tools;
            };
            RunAtLoad = true;
            KeepAlive = true;
            ThrottleInterval = 10;
            StandardOutPath = "/tmp/llama-router.log";
            StandardErrorPath = "/tmp/llama-router.error.log";
          };
        }
        else {
          systemd.user.services.llama-router = {
            description = "Local llama.cpp router";
            wantedBy = ["default.target"];
            path = tools;
            serviceConfig = {
              ExecStart = lib.escapeShellArgs serverArgs;
              Restart = "on-failure";
              RestartSec = 10;
            };
          };
        }
      ))
    ];
  };
}
