# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: let
  inherit (self) commonModules;
  account = {
    config,
    pkgs,
    ...
  }: {
    imports = [
      commonModules.shared-secrets
      commonModules.secret-dotfiles
      commonModules.home-secrets
    ];

    my.secretDotfiles.enable = true;

    sops.secrets."passwords/nicolas/hashed" = {
      neededForUsers = pkgs.stdenv.isLinux;
    };

    my.userProfiles.personal = {
      username = "nicolas";
      fullName = "Nicolas";
      email = "nicolas@tudominio.com";
      description = "Personal Account - Main to use";
      isSystem = false;
      isAdmin = true;
      isNetworkManager = true;
      hashedPasswordFile = config.sops.secrets."passwords/nicolas/hashed".path;
      extraGroups = ["docker"];
    };

    programs.gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
  };
  settings = {
    pkgs,
    lib,
    config,
    ...
  }: let
    inherit (lib) mkIf;
    inherit (pkgs.stdenv.hostPlatform) isDarwin;
    sopsConf = {
      owner = config.my.userProfiles.personal.username or  "nicolas";
    };
  in {
    imports = with self.applicationModules; [glow newsboat];
    sops.secrets = {
      "profiles/personal/ssh/private_key" = sopsConf;
      "profiles/personal/gpg/private_key" = sopsConf;
      "profiles/personal/gpg/public_key" = sopsConf;
      "profiles/personal/gpg/key_id" = sopsConf;
    };

    users.users.${sopsConf.owner}.packages = with pkgs; [
      lynx
      btop
      htop
      ctop
      glab
      unstable.typescript # tsc LSP (TypeScript 7 Go rewrite) requires TS 7 on PATH
    ];

    my = {
      casks = mkIf isDarwin [
        "zen"
      ];
      brews = [
        "xcode-build-server"
        "espeak-ng" # GLaDOS TTS phonemizer dependency
      ];
      apps = {
        github-cli.enable = true;
        glow.enable = true;
        newsboat.enable = true;
        firefox.enable = true;
        firefox-developer-edition.enable = isDarwin;
      };
    };

    programs = {
      sops.gpg = {
        enable = true;
        keys = [
          {
            name = "personal-key";
            publicKey = config.sops.secrets."profiles/personal/gpg/public_key".path;
            privateKey = config.sops.secrets."profiles/personal/gpg/private_key".path;
          }
        ];
      };

      # workspaces declarados en el archivo de identidades del host
      git-identity.enable = true;
    };
  };
in {
  flake.profileModules.personal.imports = [account settings];
  flake.profileModules.personal-settings = settings;
}
