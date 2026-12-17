# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
let
  f = builtins.getFlake (toString ../..);
  inherit (f.inputs.nixpkgs) lib;
  owners = {
    aperture-bootstrap = "root";
    aperture-science = "nicolas";
    black-mesa = "pihole";
    kanagawa = "nicolas";
    linux-bootstrap = "root";
    marco = "root";
    motherbase = "nicolas";
    msf = "media";
    outer-heaven = "nicolas";
    polo = "root";
    steamdeck = "deck";
    valve = "root";
  };
  names = map (package: package.pname or package.name);
  hosts = f.darwinConfigurations // f.nixosConfigurations;
  allUnique = values: builtins.length values == builtins.length (lib.unique values);
  check = name: host: let
    cfg = host.config;
    role = cfg.my.userProfiles.${cfg.my.primaryProfile};
    user = cfg.users.users.${role.username};
    inventory = f.lib.hostInventory.${name};
    casks = map (cask: cask.name) (cfg.homebrew.casks or []);
    terminalApps = ["bat" "glow" "newsboat" "yazi" "zoxide"];
  in
    assert role.username == owners.${name};
    assert role.useExistingAccount == (role.username == "root");
    assert inventory.users ? ${role.username};
    assert allUnique casks;
    assert inventory.platform
    == "Darwin"
    -> lib.count (package: lib.getName package == "google-cloud-sdk") cfg.environment.systemPackages == 1;
    assert cfg.my ? apps -> allUnique (map (package: package.outPath) cfg.environment.systemPackages);
    assert builtins.all (app:
      !(cfg.my.apps.${app}.enable or false)
      || (builtins.elem app (names user.packages)
        && !(builtins.elem app (names cfg.environment.systemPackages))))
    terminalApps; true;
in
  assert builtins.attrNames hosts == builtins.attrNames owners;
    lib.mapAttrs check hosts
