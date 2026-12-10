# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: let
  inherit (self) commonModules;
  account = {
    imports = [
      commonModules.home-secrets
    ];

    my.userProfiles.media = {
      username = "media";
      fullName = "Media Server";
      email = "media@local";
      description = "Media Server User - own config";
      isSystem = true;
      isAdmin = false;
      isNetworkManager = true;
      extraGroups = ["docker"];
      createHome = true;
      shell = "/usr/bin/false";
    };

    programs.gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    system.activationScripts.postActivation.text = ''
      mkdir -p /opt/media
      chown -R media:staff /opt/media 2>/dev/null || chown -R media:media /opt/media || true
      chmod 700 /opt/media
    '';
  };
  settings = {config, ...}: {
    sops.secrets = {
      "profiles/mediaserver/ssh/private_key" = {};
      "profiles/mediaserver/gpg/private_key" = {};
      "profiles/mediaserver/gpg/public_key" = {};
      "profiles/mediaserver/gpg/key_id" = {};
    };

    programs = {
      sops.gpg = {
        enable = true;
        keys = [
          {
            name = "mediaserver-key";
            publicKey = config.sops.secrets."profiles/mediaserver/gpg/public_key".path;
            privateKey = config.sops.secrets."profiles/mediaserver/gpg/private_key".path;
          }
        ];
      };

      git-identity = {
        enable = true;
        workspaces.mediaserver = {
          directory = "~/Projects/**";
          realName = "Nicolas Villarroel";
          email = "nmartinezv@icloud.com";
          gpg = {
            enable = true;
            keyId = config.sops.secrets."profiles/mediaserver/gpg/key_id".path;
          };
          ssh = {
            enable = true;
            privateKey = config.sops.secrets."profiles/mediaserver/ssh/private_key".path;
          };
        };
      };
    };
  };
in {
  flake.profileModules.mediaserver.imports = [account settings];
}
