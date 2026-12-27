# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# Darwin host: kanagawa — personal MacBook Pro (Apple Silicon).
{
  self,
  inputs,
  ...
}: let
  inherit (inputs) nix-darwin nix-homebrew sops-nix secrets mac-app-util;
in {
  flake.darwinConfigurations.kanagawa = nix-darwin.lib.darwinSystem {
    specialArgs = {
      inherit self inputs;
      hostName = "kanagawa";
    };

    modules =
      [
        sops-nix.darwinModules.sops
        nix-homebrew.darwinModules.nix-homebrew
        mac-app-util.darwinModules.default
      ]
      ++ [
        self.darwinModules.workstation-base
        self.applicationModules.matcha
        self.applicationModules.nlm
        self.applicationModules.colab-cli
        self.applicationModules.cliamp
        self.applicationModules.artcraft
        self.applicationModules.obs
        self.darwinModules.tiling
        self.developmentModules.ios-terminal
        self.profileModules.personal
        self.profileModules.bbook
        self.profileModules.company
        self.profileModules.aws-credentials
      ]
      ++ [{my.primaryProfile = "personal";}]
      ++ [
        ({pkgs, ...}: {
          system.defaults.dock.persistent-apps = [
            "/Applications/WezTerm.app"
            "/Applications/Typora.app"
            "/Applications/Zen.app"
          ];
          my = {
            apps = {
              qmk.enable = true;
              cliamp.enable = true;
              artcraft.enable = true;
              obs.enable = true;
              matcha.enable = true;
              glados-tts.enable = true;
              nlm.enable = true;
              colab-cli.enable = true;
              claude-code.enable = true;
              opencode.enable = true;
              gemini-cli.enable = true;
              llama = {
                enable = true;
                package = pkgs.unstable.llama-cpp;
                server.enable = true;
                host = "127.0.0.1";
                port = 8080;
                maxModels = 1;
              };
            };

            services.tiling.enable = true;
            packages = with pkgs; [
              lua5_4
              taplo
              rclone
              tdf
              go-task
              ffmpeg
              (piper-tts.override {
                withTrain = false;
                withHTTP = false;
                withAlignment = false;
              })
              mpv
              yq-go
              yamllint
              (unstable.markitdown.overridePythonAttrs (old: {
                dependencies = old.dependencies ++ (with unstable.markitdown.optional-dependencies; docx ++ pdf ++ pptx ++ xlsx ++ xls);
              }))
            ];
            hostSecrets.file = "${secrets.outPath}/hosts/kanagawa.yaml";

            wallpaper = {
              enable = true;
              path = "${self}/assets/wp/kanagawa-fullsize.jpg";
              fileName = "kanagawa-fullsize.jpg";
            };

            casks = ["typora"];

            development = {
              containers = {
                useSecrets = false;
              };
              ios-terminal.enable = true;
            };
          };

          programs.git-identity.workspaces = rec {
            personal = {
              directory = "~/Projects/Personal";
              realName = "Nicolas Villarroel Martinez";
              email = "nmartinezv@icloud.com";
              gpg = {
                enable = true;
                keyId = "/run/secrets/profiles/personal/gpg/key_id";
              };
              ssh = {
                enable = true;
                privateKey = "/run/secrets/profiles/personal/ssh/private_key";
              };
            };
            vaults = personal // {directory = "~/.vaults";};
          };
        })
      ];
  };
}
