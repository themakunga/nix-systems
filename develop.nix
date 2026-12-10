# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{pkgs}: {
  packages = with pkgs; [
    actionlint
    alejandra
    commitlint
    deadnix
    git
    gnumake
    gnused
    jq
    nixd
    nodejs
    openssh
    pre-commit
    prettier
    (callPackage ./packages/test-python/package.nix {})
    shellcheck
    sops
    statix
  ];
}
