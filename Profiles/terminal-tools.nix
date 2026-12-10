# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.profileModules.terminal-tools = {
    config,
    pkgs,
    ...
  }: let
    # gws-tui — not in nixpkgs; patches in tokyonight-storm palette
    user = config.my.userProfiles.${config.my.primaryProfile}.username;
    gws-tui = pkgs.callPackage ../packages/gws-tui/package.nix {};
  in {
    imports = with self.applicationModules; [bat yazi zoxide];
    users.users.${user}.packages =
      [pkgs.unstable.tuxedo gws-tui pkgs.cmatrix pkgs.cbonsai pkgs.pipes pkgs.nyancat]
      ++ pkgs.lib.optional (!(config.my.development.python.enable or false)) pkgs.uv;
    my = {
      agentWiki.enable = true;
      claudeHooks.enable = true;
      dotfiles.enable = true;
      dotfiles.packages = [
        {
          name = "scripts";
          output-name = "scripts";
        }
      ];
      apps = {
        bat.enable = true;
        yazi.enable = true;
        zoxide.enable = true;
      };
    };
  };
}
