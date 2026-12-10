# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado: Profile GLaDOS
# =========================================================
{self, ...}: let
  inherit (self) commonModules;
  account = {
    lib,
    pkgs,
    ...
  }: let
    isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
  in {
    imports = [
      commonModules.home-secrets
    ];

    users =
      {
        users.glados =
          {
            uid = 466;
            home = "/opt/glados";
            description = lib.mkDefault "Service Account para IA Local";
          }
          // lib.optionalAttrs isDarwin {
            gid = 466; # Darwin usa el ID numérico para el grupo primario
          }
          // lib.optionalAttrs (!isDarwin) {
            group = "glados"; # NixOS usa el nombre del grupo como string
          };

        groups.glados = {gid = 466;};
      }
      // lib.optionalAttrs isDarwin {
        knownUsers = ["glados"];
        knownGroups = ["glados"];
      };

    my.userProfiles.glados = {
      username = "glados";
      fullName = "GLaDOS";
      email = "glados@aperturescience.com";
      description = "Aperture Science Core AI";
      isSystem = true;
      isAdmin = false;
      isNetworkManager = false;
      extraGroups = ["docker"];
      createHome = false;
      shell = "/usr/sbin/nologin";
    };

    # Usamos un bloque de activación universal y dejamos que Bash resuelva el SO.
    system.activationScripts.postActivation.text = ''
      echo "=> Configurando la jaula de GLaDOS en /opt/glados..."
      mkdir -p /opt/glados

      if [ "$(uname)" = "Darwin" ]; then
        # En macOS: GLaDOS es la dueña, admin (nicolas) tiene acceso total
        chown -R glados:admin /opt/glados 2>/dev/null || true
        chmod 770 /opt/glados
      else
        # En Linux: Seguridad estricta
        chown -R glados:glados /opt/glados 2>/dev/null || true
        chmod 700 /opt/glados
      fi
    '';
  };
  settings = {
    config,
    pkgs,
    ...
  }: let
    inherit (pkgs.stdenv.hostPlatform) isDarwin;

    # Extraemos tu usuario de forma segura
    primaryUserName = config.my.primaryUser.username or "nicolas";

    # Si es macOS, tú eres el dueño. Si es Linux, es GLaDOS.
    secretOwner =
      if isDarwin
      then primaryUserName
      else "glados";

    sopsConf = {
      owner = secretOwner;
    };

    # Helpers para las rutas dinámicas de SOPS
    gladosSecrets = {
      sshKey = config.sops.secrets."profiles/glados/ssh/private_key".path;
      gpgPriv = config.sops.secrets."profiles/glados/gpg/private_key".path;
      gpgPub = config.sops.secrets."profiles/glados/gpg/public_key".path;
      gpgId = config.sops.secrets."profiles/glados/gpg/key_id".path;
    };
  in {
    sops.secrets = {
      "profiles/glados/ssh/private_key" = sopsConf;
      "profiles/glados/gpg/private_key" = sopsConf;
      "profiles/glados/gpg/public_key" = sopsConf;
      "profiles/glados/gpg/key_id" = sopsConf;
    };

    my.packages = pkgs.lib.optional (!(config.my.ollama.enable or false)) pkgs.ollama;

    programs = {
      sops.gpg = {
        enable = true;
        keys = [
          {
            name = "glados-key";
            publicKey = gladosSecrets.gpgPub;
            privateKey = gladosSecrets.gpgPriv;
          }
        ];
      };

      git-identity = {
        enable = true;
        workspaces.zeroclaw = {
          directory = "/opt/glados/**";
          realName = "GLaDOS (ZeroClaw)";
          email = "glados@aperturescience.com";
          gpg = {
            enable = true;
            keyId = gladosSecrets.gpgId;
          };
          ssh = {
            enable = true;
            privateKey = gladosSecrets.sshKey;
          };
        };
      };
    };
  };
in {
  flake.profileModules.glados.imports = [account settings];
}
