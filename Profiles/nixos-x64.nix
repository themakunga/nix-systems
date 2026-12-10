# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# Common configuration for all of Nicolas's x86_64 NixOS machines.
# Included automatically via nixos.base bundle → profileModules.
{self, ...}: {
  flake.profileModules.nixos-x64 = {
    imports = [self.applicationModules.newsboat];
    my = {
      dotfiles.enable = true;
      keyboard.enable = true;
      apps.tailscale-core.enable = true;
      apps.newsboat.enable = true;
    };
  };
}
