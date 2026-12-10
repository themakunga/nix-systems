# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# Run: nix eval --impure --json --file .test/tests/check-aperture-sudo.nix
let
  flake = builtins.getFlake (toString ../..);
  cfg = flake.nixosConfigurations.aperture-science.config;
in
  assert cfg.security.sudo.enable;
  assert !cfg.security.sudo.wheelNeedsPassword;
  assert builtins.elem "wheel" cfg.users.users.nicolas.extraGroups;
  assert !(builtins.elem "wheel" (cfg.users.users.glados.extraGroups or [])); {nicolasPasswordlessSudo = true;}
