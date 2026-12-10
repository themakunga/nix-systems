# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# Run: nix eval --impure --json --file .test/tests/check-aperture-agents.nix
let
  flake = builtins.getFlake (toString ../..);
  cfg = flake.nixosConfigurations.aperture-science.config;
  names = map (p: p.pname or p.name) cfg.environment.systemPackages;
in
  assert cfg.my.apps.opencode.enable;
  assert !(cfg.my.apps.codex.enable || cfg.my.apps.claude-code.enable || cfg.my.apps.gemini-cli.enable);
  assert !(cfg.systemd.services ? zeroclaw);
  assert builtins.all (name: builtins.elem name names) ["opencode" "obsidian" "gh"];
  assert cfg.sops.secrets."applications/gh/token".owner == "nicolas";
  assert cfg.sops.secrets."applications/gh/token".mode == "0400";
  assert cfg.my.agentWiki.githubTokenFile == cfg.sops.secrets."applications/gh/token".path;
  assert cfg.system.activationScripts.seedUbMode.deps == ["users"];
  assert builtins.isString cfg.system.build.toplevel.drvPath; {opencodeAndActivation = true;}
