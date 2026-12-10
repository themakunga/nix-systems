# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# === DOCUMENTATION ===
# File: dock.nix
# Path: ./modules/darwin/dock.nix
# Description: Módulo de configuración para la infraestructura.
# =====================
{
  flake.darwinModules.dock = {
    config,
    lib,
    ...
  }: {
    system.defaults.dock = {
      autohide = true;
      minimize-to-application = true;
      show-recents = false;
      persistent-apps = lib.mkBefore [
        "/System/Applications/Apps.app"
        "/Applications/Safari.app"
        "/System/Applications/Mail.app"
        "/System/Applications/Calendar.app"
        "/System/Applications/Notes.app"
      ];
      # macOS provides the divider and the Trash after this section.
      persistent-others = [
        {folder = "${config.users.users.${config.system.primaryUser}.home}/Downloads";}
      ];
    };
  };
}
