# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# Run: nix eval --impure --json --file .test/tests/check-aperture-workspace.nix
let
  f = builtins.getFlake (toString ../..);
  cfg = f.nixosConfigurations.aperture-science.config;
  names = map (p: p.pname or p.name) cfg.environment.systemPackages;
in
  assert cfg.my.apps.opencode.enable;
  assert cfg.my.dotfiles.user == "nicolas";
  assert cfg.my.dotfiles.home == "/home/nicolas";
  assert builtins.all (n: builtins.elem n names) ["opencode" "lua" "taplo" "jq"];
  assert builtins.all (d: builtins.elem d cfg.system.activationScripts.seedAgentWorkspace.deps)
  ["setupSecrets" "stowDotfiles" "agent-wiki-setup" "seedUbMode"];
  assert builtins.all (h: builtins.match ".*shared-workspace.py.*" f.darwinConfigurations.${h}.config.system.activationScripts.postActivation.text != null)
  ["kanagawa" "outer-heaven"]; {sharedAgentWorkspaceAcrossHosts = true;}
