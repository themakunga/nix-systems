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
        self.applicationModules.google-colab-cli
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
              tdf
              (let
                espeak =
                  (unstable.espeak-ng.override {
                    asyncSupport = false;
                    klattSupport = false;
                    mbrolaSupport = false;
                    pcaudiolibSupport = false;
                    sonicSupport = false;
                    speechPlayerSupport = false;
                  }).overrideAttrs (old: {
                    src = unstable.fetchFromGitHub {
                      owner = "espeak-ng";
                      repo = "espeak-ng";
                      rev = "724808c5a83f9ef95fdd0db886ba7ba537ff224a";
                      hash = "sha256-Nh8GqhHBmKMeadrsHrCQ/4F4kEuheu0DuIXF1QiOmNw=";
                    };
                    patches = [];
                    buildInputs = (old.buildInputs or []) ++ [unstable.sonic];
                    NIX_CFLAGS_COMPILE = (old.NIX_CFLAGS_COMPILE or "") + " -DN_PATH_HOME=4096";
                    postPatch =
                      (old.postPatch or "")
                      + ''
                        sed -i -E '/^  ipa (tS|dZ|S|N|X)$/d' phsource/ph_kyrgyz
                      '';
                  });
                piper =
                  (unstable.piper-tts.override {
                    withTrain = true;
                    withHTTP = false;
                    withJapanese = false;
                  }).overridePythonAttrs (_: {
                    buildInputs = [espeak];
                    version = "1.9.2";
                    src = unstable.fetchFromGitHub {
                      owner = "OHF-Voice";
                      repo = "piper1-gpl";
                      rev = "cb32f9bd2cbb308aa01bb2c5503190654d22641d";
                      hash = "sha256-tK9xXGsyT8mWSr9H1wejH76Z+mY1K/HZCVh2hA9j7fY=";
                    };
                    patches = [];
                    postPatch = ''
                      cat > CMakeLists.txt <<'CMAKE'
                      cmake_minimum_required(VERSION 3.26)
                      project(piper LANGUAGES C CXX)
                      find_package(Python COMPONENTS Development.Module Development.SABIModule REQUIRED)
                      find_package(PkgConfig REQUIRED)
                      pkg_check_modules(ESPEAKNG REQUIRED IMPORTED_TARGET espeak-ng)
                      add_library(espeakbridge MODULE src/piper_tts/espeakbridge.c)
                      target_link_libraries(espeakbridge PRIVATE PkgConfig::ESPEAKNG Python::SABIModule)
                      set_target_properties(espeakbridge PROPERTIES PREFIX "")
                      install(TARGETS espeakbridge LIBRARY DESTINATION .)
                      CMAKE
                    '';
                    postBuild = ''
                      cythonize --inplace src/piper_tts/train/vits/monotonic_align/core.pyx
                    '';
                    postInstall = ''
                      package="$out/${unstable.python3.sitePackages}/piper_tts"
                      ln -s ${espeak}/share/espeak-ng-data "$package/espeak-ng-data"
                      target="$package/train/vits/monotonic_align/monotonic_align"
                      mkdir -p "$target"
                      cp src/piper_tts/train/vits/monotonic_align/core*.so "$target/"
                    '';
                    preCheck = ''
                      export NUMBA_CACHE_DIR="$TMPDIR/piper-numba"
                      mkdir -p "$NUMBA_CACHE_DIR"
                    '';
                    pythonImportsCheck = ["piper_tts" "piper_tts.train" "piper_tts.train.vits"];
                  });
                python = unstable.python3.withPackages (ps: [(ps.toPythonModule piper)]);
              in
                writeShellScriptBin "piper-train" ''
                  export NUMBA_CACHE_DIR="''${NUMBA_CACHE_DIR:-''${XDG_CACHE_HOME:-$HOME/.cache}/piper-train/numba}"
                  mkdir -p "$NUMBA_CACHE_DIR"
                  exec ${python}/bin/python3 -m piper_tts.train "$@"
                '')
              ffmpeg
              mpv
            ];

            casks = ["tigervnc" "miniconda" "qmk-toolbox"];
            brews = ["googleworkspace-cli"];

            services.tiling.enable = true;

            apps = {
              bruno.enable = true;
              dbeaver.enable = true;
              google-colab-cli.enable = true;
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
