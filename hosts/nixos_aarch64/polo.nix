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
  flake.nixosConfigurations.polo = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {
      inherit self inputs;
      hostName = "polo";
    };
    modules = [
      self.rpiModules.base
      self.rpiModules.sd-zero2w
      self.nixosModules.travel-router
      self.profileModules.root
      {
        my.primaryProfile = "root";
        boot.kernel.sysctl = {
          "net.ipv4.ip_forward" = 1;
          "net.ipv6.conf.all.forwarding" = 1;
        };
      }
    ];
  };
}
