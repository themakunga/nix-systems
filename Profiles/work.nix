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
      commonModules.home-secrets
    ];

    sops.secrets."passwords/nicolas/hashed" = {
      neededForUsers = pkgs.stdenv.isLinux;
    };

    my.userProfiles.work = {
      username = "nicolas";
      fullName = "Nicolas [Tu Apellido]";
      email = "nicolas@tu-empresa.com";
      description = "Work Account - To use in work pc/mac";
      isSystem = false;
      isAdmin = true;
      isNetworkManager = false;
      hashedPasswordFile = config.sops.secrets."passwords/nicolas/hashed".path;
    };

    programs.gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
  };
  settings = {
    config,
    pkgs,
    ...
  }: let
    sopsConf = {
      owner = config.my.userProfiles.work.username or "nicolas";
    };
  in {
    sops.secrets = {
      "profiles/work/ssh/private_key" = sopsConf;
      "profiles/work/gpg/private_key" = sopsConf;
      "profiles/work/gpg/public_key" = sopsConf;
      "profiles/work/gpg/key_id" = sopsConf;
    };

    my = {
      packages = with pkgs; [
      ];
      casks = [
        "typora"
      ];
      masApps = {
        "Termius" = 1176074088;
      };
    };

    programs = {
      sops.gpg = {
        enable = true;
        keys = [
          {
            name = "work-key";
            publicKey = config.sops.secrets."profiles/work/gpg/public_key".path;
            privateKey = config.sops.secrets."profiles/work/gpg/private_key".path;
          }
        ];
      };

      # workspace declarado en el archivo de identidades del host
      git-identity.enable = true;
    };
  };
in {
  flake.profileModules.work.imports = [account settings self.profileModules.personal-settings self.profileModules.glados];
}
