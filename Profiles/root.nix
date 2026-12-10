# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.profileModules.root = {
    imports = [self.commonModules.userProfiles];
    my.userProfiles.root.useExistingAccount = true;
  };
}
