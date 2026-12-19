# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{pkgs}: let
  python = pkgs.python3.withPackages (ps: [ps.pyyaml ps.jsonschema]);
in
  pkgs.writeShellScriptBin "glados-agent" ''
    for vault in "$HOME/.vaults/amgmt" "$HOME/.vaults/agent-wiki"; do
      if [ -f "$vault/skills/agent-glados/scripts/glados.py" ]; then
        exec ${python}/bin/python3 "$vault/skills/agent-glados/scripts/glados.py" --vault "$vault" "$@"
      fi
    done
    echo "GLaDOS skill is unavailable beneath ~/.vaults" >&2
    exit 1
  ''
