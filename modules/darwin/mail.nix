# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# === DOCUMENTATION ===
# File: mail.nix
# Path: ./modules/darwin/mail.nix
# Description: Módulo de configuración para la infraestructura.
# =====================
{
  flake.darwinModules.mail = {
    config,
    lib,
    ...
  }: let
    user = config.system.primaryUser;
    home = config.users.users.${user}.home;
  in {
    system.activationScripts.postActivation.text = lib.mkAfter ''
      echo "=> Installing AOL new mail sound..."
      /usr/bin/install -d -o ${lib.escapeShellArg user} -m 755 ${lib.escapeShellArg "${home}/Library/Sounds"}
      /usr/bin/install -o ${lib.escapeShellArg user} -m 644 ${../../assets/sounds/aol-youve-got-mail.wav} ${lib.escapeShellArg "${home}/Library/Sounds/AOL You've Got Mail.wav"}
      if ! /usr/bin/sudo -H -u ${lib.escapeShellArg user} /usr/bin/defaults write com.apple.mail MailSound -string "AOL You've Got Mail"; then
        echo "Select AOL You've Got Mail in Mail > Settings > General > New message sound (macOS protected Mail preferences)." >&2
      fi
    '';
  };
}
