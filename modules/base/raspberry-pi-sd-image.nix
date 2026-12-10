# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.rpiModules.sd-zero2w.imports = [
    self.rpiModules.hardware-rpi-zero2w
    self.rpiModules.sd-image
  ];

  flake.rpiModules.sd-pi5.imports = [
    self.rpiModules.hardware-rpi5
    self.rpiModules.sd-image-rpi5
  ];
}
