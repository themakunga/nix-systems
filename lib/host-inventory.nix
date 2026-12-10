# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{
  self,
  lib,
  ...
}: let
  names = map (package: package.pname or package.name);
  uniqueNames = packages: lib.sort builtins.lessThan (lib.unique (names packages));
  hostInventory = platform: host: let
    cfg = host.config;
    profiles = cfg.my.userProfiles or {};
    primary = cfg.my.primaryProfile or null;
    roles = lib.groupBy (role: profiles.${role}.username) (builtins.attrNames profiles);
    apps = lib.filterAttrs (_: app: app.enable) (cfg.my.apps or {});
    systemApps = lib.filterAttrs (_: app: app.level == "system") apps;
    userApps = lib.filterAttrs (_: app: app.level == "user") apps;
    target = app:
      if app.targetUser != null
      then app.targetUser
      else profiles.${primary}.username;
  in {
    inherit platform primary;
    hostPlatform = host.pkgs.stdenv.hostPlatform.system;
    system = {
      apps = builtins.attrNames systemApps;
      packages = uniqueNames cfg.environment.systemPackages;
      casks = lib.sort builtins.lessThan (map (cask: cask.name) (cfg.homebrew.casks or []));
      brews = lib.sort builtins.lessThan (map (brew: brew.name) (cfg.homebrew.brews or []));
    };
    users =
      lib.mapAttrs (name: profileNames: {
        profiles = profileNames;
        apps = builtins.attrNames (lib.filterAttrs (_: app: target app == name) userApps);
        packages = uniqueNames (cfg.users.users.${name}.packages or []);
      })
      roles;
  };
in {
  flake.lib.hostInventory =
    (lib.mapAttrs (_: hostInventory "Darwin") self.darwinConfigurations)
    // (lib.mapAttrs (_: hostInventory "NixOS") self.nixosConfigurations);
}
