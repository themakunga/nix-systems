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

    sops.secrets."passwords/nicolas/hashed" = {
      neededForUsers = true;
    };

    my.userProfiles.nicolas-server = {
      username = "nicolas";
      fullName = "Nicolas Server";
      email = "nicolas-server@local";
      description = "Nicolas server - server manager account";
      isSystem = true;
      isAdmin = true;
      isNetworkManager = true;
      hashedPasswordFile = config.sops.secrets."passwords/nicolas/hashed".path;
      # Runtime es Podman con dockerCompat (ver applicationModules.podman);
      # el grupo real del socket es "podman", no "docker".
      extraGroups = ["podman"];
    };

    # Podman rootless necesita rangos sub-UID/GID para mapear namespaces de
    # usuario dentro de los contenedores; sin esto /etc/subuid queda vacío
    # y "podman compose up" falla con "no subuid ranges found".
    users.users.nicolas.autoSubUidGidRange = true;

    # Rootless Podman containers (restart: unless-stopped) live in nicolas's user
    # manager. Without linger, systemd stops it when the last SSH session closes
    # and every container dies (cloudflared tunnels included).
    users.users.nicolas.linger = true;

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
      "profiles/nicolas-server/ssh/private_key" = {};
      "profiles/nicolas-server/gpg/private_key" = {};
      "profiles/nicolas-server/gpg/public_key" = {};
      "profiles/nicolas-server/gpg/key_id" = {};
    };

    programs = {
      sops.gpg = {
        enable = true;
        keys = [
          {
            name = "nicolas-server-key";
            publicKey = config.sops.secrets."profiles/nicolas-server/gpg/public_key".path;
            privateKey = config.sops.secrets."profiles/nicolas-server/gpg/private_key".path;
          }
        ];
      };

      git-identity = {
        enable = true;
        workspaces.nicolas-server = {
          directory = "~/Projects";
          realName = "Nicolas Villarroel";
          email = "nmartinezv@icloud.com";
          gpg = {
            enable = true;
            keyId = config.sops.secrets."profiles/nicolas-server/gpg/key_id".path;
          };
          ssh = {
            enable = true;
            privateKey = config.sops.secrets."profiles/nicolas-server/ssh/private_key".path;
          };
        };
      };
    };
  };
in {
  flake.profileModules.nicolas-server.imports = [account settings];
}
