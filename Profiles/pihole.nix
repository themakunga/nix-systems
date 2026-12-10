# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: let
  inherit (self) commonModules;
  account = {config, ...}: {
    imports = [
      commonModules.home-secrets
    ];

    sops.secrets."passwords/pihole/hashed" = {
      neededForUsers = true;
    };

    my.userProfiles.nicolas-pihole = {
      username = "pihole";
      fullName = "PiHole Admin";
      email = "pihole@local";
      description = "PiHole - server manager account";
      isSystem = true;
      isAdmin = true;
      isNetworkManager = true;
      hashedPasswordFile = config.sops.secrets."passwords/pihole/hashed".path;
      extraGroups = ["docker"];
    };

    programs.gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    system.activationScripts.postActivation.text = ''
      mkdir -p /opt/pihole
      chown -R pihole:staff /opt/pihole 2>/dev/null || chown -R pihole:pihole /opt/pihole || true
      chmod 700 /opt/pihole
    '';
  };
  settings = {config, ...}: {
    sops.secrets = {
      "profiles/nicolas-pihole/ssh/private_key" = {};
      "profiles/nicolas-pihole/gpg/private_key" = {};
      "profiles/nicolas-pihole/gpg/public_key" = {};
      "profiles/nicolas-pihole/gpg/key_id" = {};
    };

    programs = {
      sops.gpg = {
        enable = true;
        keys = [
          {
            name = "pihole-key";
            publicKey = config.sops.secrets."profiles/nicolas-pihole/gpg/public_key".path;
            privateKey = config.sops.secrets."profiles/nicolas-pihole/gpg/private_key".path;
          }
        ];
      };

      git-identity = {
        enable = true;
        workspaces.pihole = {
          directory = "~/Projects";
          realName = "Nicolas Villarroel";
          email = "nmartinezv@icloud.com";
          gpg = {
            enable = true;
            keyId = config.sops.secrets."profiles/nicolas-pihole/gpg/key_id".path;
          };
          ssh = {
            enable = true;
            privateKey = config.sops.secrets."profiles/nicolas-pihole/ssh/private_key".path;
          };
        };
      };
    };
  };
in {
  flake.profileModules.pihole.imports = [account settings];
}
