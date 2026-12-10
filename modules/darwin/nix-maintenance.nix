# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{
  flake.darwinModules.nix-maintenance = {lib, ...}: {
    nix = {
      enable = true;
      # Gestión automática de espacio en el Nix store (macOS / nix-darwin)
      gc = {
        automatic = true;
        # launchd: domingos a las 03:00
        interval = {
          Weekday = 0;
          Hour = 3;
          Minute = 0;
        };
        options = "--delete-older-than 14d";
      };
      settings = {
        auto-optimise-store = true;
        min-free = 5368709120; # 5 GB
        max-free = 10737418240; # 10 GB
      };
    };

    # GitHub token para que nix daemon use API autenticada (5000 req/h vs 60).
    # /etc/nix/nix.conf es un symlink al store — no se edita en activación.
    # builtins.readFile lo bake en el nix.conf que genera nix-darwin en eval-time.
    # ponytail: token en nix store (world-readable), ok en máquina personal.
    #           Migrar a sops si hay multi-usuario o si el token es de alto privilegio.
    nix.settings.access-tokens =
      lib.optional
      (builtins.pathExists /etc/nix/github-token)
      "github.com=${lib.fileContents /etc/nix/github-token}";
  };
}
