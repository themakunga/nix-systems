# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{
  flake.nixosModules.travel-router = {
    lib,
    pkgs,
    ...
  }: {
    system.stateVersion = "26.05";
    users.users.root.openssh.authorizedKeys.keys = [
      (builtins.fromJSON (builtins.readFile ../../public_keys.json)).ssh.personal.public_key
    ];
    services.openssh.settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "prohibit-password";
    };
    services.tailscale.enable = true;
    networking.firewall.allowedUDPPorts = [41641];
    networking.firewall.checkReversePath = lib.mkDefault "loose";
    environment.systemPackages = with pkgs; [tailscale iw];
  };
}
