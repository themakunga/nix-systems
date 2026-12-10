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

    sops.secrets."passwords/nicolas-admin/hashed" = {
      neededForUsers = true;
    };

    my.userProfiles.nicolas-admin = {
      username = "nicolas";
      fullName = "Nicolas Admin";
      email = "nicolas-admin@local";
      description = "Nicolas - admin manager account";
      isSystem = true;
      isAdmin = true;
      isNetworkManager = true;
      hashedPasswordFile = config.sops.secrets."passwords/nicolas-admin/hashed".path;
      extraGroups = ["docker"];
    };

    programs.gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    system.activationScripts.postActivation.text = ''
      mkdir -p /opt/nicolas
      chown -R nicolas:staff /opt/nicolas 2>/dev/null || chown -R nicolas:nicolas /opt/nicolas || true
      chmod 700 /opt/nicolas
    '';
  };
  settings = {config, ...}: {
    sops.secrets = {
      "profiles/nicolas-admin/ssh/private_key" = {};
      "profiles/nicolas-admin/gpg/private_key" = {};
      "profiles/nicolas-admin/gpg/public_key" = {};
      "profiles/nicolas-admin/gpg/key_id" = {};
    };

    programs = {
      sops.gpg = {
        enable = true;
        keys = [
          {
            name = "admin-key";
            publicKey = config.sops.secrets."profiles/nicolas-admin/gpg/public_key".path;
            privateKey = config.sops.secrets."profiles/nicolas-admin/gpg/private_key".path;
          }
        ];
      };

      git-identity = {
        enable = true;
        workspaces.nicolas-admin = {
          directory = "~/Repositories";
          realName = "Nicolas Villarroel Martinez.";
          email = "nmartinezv@icloud.com";
          gpg = {
            enable = true;
            keyId = config.sops.secrets."profiles/nicolas-admin/gpg/key_id".path;
          };
          ssh = {
            enable = true;
            privateKey = config.sops.secrets."profiles/nicolas-admin/ssh/private_key".path;
          };
        };
      };
    };
  };
in {
  flake.profileModules.nicolas-admin.imports = [account settings];
}
