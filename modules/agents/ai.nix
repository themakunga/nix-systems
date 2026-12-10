# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{self, ...}: {
  flake.applicationModules.ai.imports = with self.applicationModules; [
    codex
    claude-code
    opencode
    gemini-cli
    llama
  ];
}
