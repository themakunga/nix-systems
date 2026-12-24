# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.rpiModules.base.imports = [
    self.commonModules.thefuck
    self.commonModules.arch.nixos.rpi
    self.commonModules.authorized-keys
    self.commonModules.network
    self.rpiModules.common
  ];

  flake.rpiModules.bootstrap-rpi5.imports = [
    self.rpiModules.base
    self.nixosModules.wifi
    self.rpiModules.sd-pi5
  ];
}
