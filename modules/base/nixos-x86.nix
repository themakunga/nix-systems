# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.nixosModules.x86-base.imports = [
    self.commonModules.thefuck
    self.applicationModules.tailscale.core
    self.commonModules.dotfiles
    self.commonModules.agent-wiki
    self.commonModules.claude-hooks
    self.commonModules.arch.nixos.x64
    self.commonModules.authorized-keys
    self.commonModules.host-secrets
    self.commonModules.network
    self.commonModules.settings
    self.commonModules.userProfiles
    self.commonModules.apps
    self.commonModules.git-identity
    self.commonModules.sops-gpg
    self.commonModules.shared-plain
    self.developmentModules.lua
    self.nixosModules.base-machine
    self.nixosModules.keyboard
    self.profileModules.terminal-tools
    self.profileModules.nixos-x64
  ];
}
