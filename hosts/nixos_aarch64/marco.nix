# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.marco = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {
      inherit self inputs;
      hostName = "marco";
    };
    modules = [
      inputs.nixos-hardware.nixosModules.raspberry-pi-5
      self.rpiModules.base
      self.rpiModules.sd-pi5
      self.nixosModules.travel-router
      self.profileModules.root
      {
        my.primaryProfile = "root";
        networking.networkmanager.enable = true;
        networking.useDHCP = false;
      }
    ];
  };
}
