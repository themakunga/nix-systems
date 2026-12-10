# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: let
  inherit (self) commonModules;
  account = {...}: {
    imports = [
      commonModules.home-secrets
    ];

    my.userProfiles.deck = {
      username = "deck";
      fullName = "Deck Handheld";
      email = "deck@tu-dominio.com";
      description = "Handheld awsewemesd";
      isSystem = true;
      isAdmin = false;
      isNetworkManager = true;
      extraGroups = ["docker"];
      createHome = true;
    };

    programs.gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
  };
  settings = {config, ...}: {
    sops.secrets = {
      "profiles/steamdeck/ssh/private_key" = {};
      "profiles/steamdeck/gpg/private_key" = {};
      "profiles/steamdeck/gpg/public_key" = {};
      "profiles/steamdeck/gpg/key_id" = {};
    };

    programs = {
      sops.gpg = {
        enable = true;
        keys = [
          {
            name = "steamdeck-key";
            publicKey = config.sops.secrets."profiles/steamdeck/gpg/public_key".path;
            privateKey = config.sops.secrets."profiles/steamdeck/gpg/private_key".path;
          }
        ];
      };

      git-identity = {
        enable = true;
        workspaces.steamdeck = {
          directory = "~/Projects";
          realName = "Nicolas Villarroel";
          email = "nmartinezv@icloud.com";
          gpg = {
            enable = true;
            keyId = config.sops.secrets."profiles/steamdeck/gpg/key_id".path;
          };
          ssh = {
            enable = true;
            privateKey = config.sops.secrets."profiles/steamdeck/ssh/private_key".path;
          };
        };
      };
    };
  };
in {
  flake.profileModules.steamdeck.imports = [account settings];
}
