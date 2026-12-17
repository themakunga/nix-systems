# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# Darwin host: outer-heaven — work MacBook Pro (Apple Silicon).
{
  self,
  inputs,
  ...
}: let
  inherit (inputs) nix-darwin nix-homebrew sops-nix secrets mac-app-util;
in {
  flake.darwinConfigurations.outer-heaven = nix-darwin.lib.darwinSystem {
    specialArgs = {
      inherit self inputs;
      hostName = "outer-heaven";
    };

    modules =
      [
        sops-nix.darwinModules.sops
        nix-homebrew.darwinModules.nix-homebrew
        mac-app-util.darwinModules.default
      ]
      ++ [
        self.darwinModules.workstation-base
        self.applicationModules.jira
        self.applicationModules.ollama
        self.applicationModules.cliamp
        self.applicationModules.tuifeed
        self.applicationModules.matcha
        self.commonModules.secret-dotfiles
        self.commonModules.shared-secrets
        self.darwinModules.linux-builder
        self.darwinModules.tiling
        self.darwinModules.bruno
        self.darwinModules.dbeaver
        self.profileModules.work
        self.profileModules.latam
        self.profileModules.thoughtworks
        self.profileModules.grainger
        self.profileModules.company
        self.profileModules.outer-heaven-workspaces
        self.profileModules.aws-credentials
      ]
      ++ [{my.primaryProfile = "work";}]
      ++ [
        ({
          config,
          pkgs,
          ...
        }: {
          sops.secrets."applications/gemini/api-key".owner = "nicolas";
          sops.secrets."applications/openai/api-key" = {
            owner = "nicolas";
            mode = "0400";
          };
          system.defaults.dock.persistent-apps = [
            "/Applications/Firefox.app"
            "/Applications/WezTerm.app"
            "/Applications/Bruno.app"
          ];
          my = {
            secretDotfiles.enable = true;
            linux-builder.enable = true;
            hostSecrets.file = "${secrets.outPath}/hosts/outer-heaven.yaml";

            wallpaper = {
              enable = true;
              path = "${self}/assets/wp/wallpaper-outer-heaven.jpg";
              fileName = "wallpaper-outer-heaven.jpg";
            };

            ollama = {
              enable = true;
              host = "127.0.0.1";
              openFirewall = false;
              models = ["qwen2.5-coder:7b"];
            };

            # work-only packages (stow/pre-commit/btop/ctop come from darwin-mac/personal profiles)
            packages = with pkgs; [
              terminal-notifier
              jdk25
              argo-workflows
              rustc
              lua5_4
              taplo
              rclone
              ffmpeg
              mpv
            ];

            casks = ["tigervnc" "miniconda" "qmk-toolbox"];
            brews = ["googleworkspace-cli"];

            services.tiling.enable = true;

            apps = {
              bruno.enable = true;
              dbeaver.enable = true;
              claude-code.enable = true;
              matcha.enable = true;
              opencode = {
                enable = true;
                disableFreeModels = true;
              };
              llama = {
                enable = true;
                profile = "qwen27b";
                server.enable = true;
              };
              jira.enable = true;
              cliamp.enable = true;
              tuifeed.enable = true;
              aws-cli.enable = true;
              gemini-cli.enable = true;
              gemini-cli.apiKeyFile = config.sops.secrets."applications/gemini/api-key".path;
              glados-tts.enable = true;
              qmk.enable = true;
              # nlm.enable = true; # disabled — hash mismatch, re-enable when fixed
            };
          };
        })
      ];
  };
}
