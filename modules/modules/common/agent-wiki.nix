# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# Módulo: commonModules.agent-wiki
# Clona el vault privado (agent-wiki) para el usuario primario
# y conecta agent/SOUL.md → vault/agents/SOUL.md.
# Idempotente: git pull si ya existe, clone si no.
_: {
  flake.commonModules.agent-wiki = {
    config,
    lib,
    pkgs,
    ...
  }: let
    inherit (lib) mkEnableOption mkOption mkIf types;
    cfg = config.my.agentWiki;
    isDarwin = pkgs.stdenv.isDarwin;
    targets =
      [
        {
          user = config.my.dotfiles.user;
          home = config.my.dotfiles.home;
        }
      ]
      ++ cfg.additionalUsers;
    script = target: let
      inherit (target) user;
      userHome =
        if target.home != null
        then target.home
        else if isDarwin
        then "/Users/${user}"
        else "/home/${user}";
    in ''
      USER_HOME="${userHome}"
      WIKI_DIR="$USER_HOME/.vaults/amgmt"
      LEGACY_WIKI_DIR="$USER_HOME/Projects/personal/amgmt"
      WIKI_REPO="${
        if cfg.githubTokenFile == null
        then "git@github.com:themakunga/amgmt.git"
        else "https://github.com/themakunga/amgmt.git"
      }"
      SOUL_LINK="$USER_HOME/.public-dotfiles/agent/SOUL.md"
      ${
        if isDarwin
        then ''run_as_user() { sudo -H -u "${user}" env HOME="$USER_HOME" "$@"; }''
        else ''run_as_user() { /run/wrappers/bin/sudo -H -u "${user}" env HOME="$USER_HOME" "$@"; }''
      }

      run_git() {
        ${
        if cfg.githubTokenFile == null
        then ''run_as_user ${pkgs.git}/bin/git "$@"''
        else ''
          run_as_user ${pkgs.runtimeShell} -c '
            export GH_TOKEN="$(cat ${lib.escapeShellArg cfg.githubTokenFile})"
            exec "$@"
          ' sh ${pkgs.git}/bin/git -c credential.helper= \
            -c 'credential.helper=!${pkgs.gh}/bin/gh auth git-credential' "$@"
        ''
      }
      }

      run_as_user mkdir -p "$USER_HOME/.vaults"
      if [ ! -e "$WIKI_DIR" ] && [ ! -L "$WIKI_DIR" ] && [ -d "$LEGACY_WIKI_DIR/.git" ]; then
        run_as_user mv "$LEGACY_WIKI_DIR" "$WIKI_DIR"
        run_as_user ln -s "$WIKI_DIR" "$LEGACY_WIKI_DIR"
      fi

      # Clone o pull — tolerante a fallo de red (offline, sin SSH key lista)
      if [ ! -d "$WIKI_DIR/.git" ]; then
        echo "=> Clonando amgmt para ${user}..."
        run_as_user mkdir -p "$(dirname "$WIKI_DIR")"
        run_git clone "$WIKI_REPO" "$WIKI_DIR" 2>/dev/null \
          || echo "=> AVISO: no se pudo clonar amgmt para ${user} (¿falta llave SSH de GitHub?); config de agentes sin enlazar."
      else
        run_git -C "$WIKI_DIR" pull origin main 2>/dev/null || true
      fi

      ${lib.optionalString (cfg.githubTokenFile != null) ''
        if [ -d "$WIKI_DIR/.git" ]; then
          run_git -C "$WIKI_DIR" config credential.https://github.com.helper '!${pkgs.gh}/bin/gh auth git-credential'
        fi
      ''}

      # Symlink SOUL.md solo cuando el vault existe
      ${lib.optionalString (config.my.apps.codex.enable or false) ''
        if [ ! -f "$WIKI_DIR/agents/SOUL.md" ]; then
          echo "Codex instructions are missing from $WIKI_DIR/agents/SOUL.md" >&2
          exit 1
        fi
      ''}
      if [ -f "$WIKI_DIR/agents/SOUL.md" ]; then
        run_as_user mkdir -p "$USER_HOME/.public-dotfiles/agent" "$USER_HOME/.codex"
        run_as_user ln -sf "$WIKI_DIR/agents/SOUL.md" "$SOUL_LINK"
        run_as_user ln -sfn "$WIKI_DIR/agents/SOUL.md" "$USER_HOME/.codex/AGENTS.md"
        ${lib.optionalString (builtins.any (name: config.my.apps.${name}.enable or false) ["codex" "claude-code" "opencode" "gemini-cli"]) ''
        if [ -d "$WIKI_DIR/stow/codex" ]; then
          if [ -L "$USER_HOME/.local/bin" ] && [ "$USER_HOME/.local/bin" -ef "$USER_HOME/.public-dotfiles/local-ai/.local/bin" ]; then
            run_as_user ${pkgs.stow}/bin/stow --restow --no-folding --dir "$USER_HOME/.public-dotfiles" --target "$USER_HOME" local-ai || exit 1
          fi
          run_as_user ${pkgs.stow}/bin/stow --no-folding --dir "$WIKI_DIR/stow" --target "$USER_HOME" codex || exit 1
        else
          echo "Shared journal configuration is missing from $WIKI_DIR/stow/codex" >&2
          exit 1
        fi
      ''}
      fi

      # Config de agentes: todo vive en amgmt; ~/.claude y ~/.codex solo enlazan.
      if [ -d "$WIKI_DIR/hooks" ]; then
        run_as_user mkdir -p "$USER_HOME/.claude/skills" "$USER_HOME/.codex"
        run_as_user ln -sfn "$WIKI_DIR/agents/SOUL.md" "$USER_HOME/.claude/CLAUDE.md"
        ${lib.optionalString (config.my.apps.gemini-cli.enable or false) ''
        run_as_user mkdir -p "$USER_HOME/.gemini"
        run_as_user ln -sfn "$WIKI_DIR/agents/SOUL.md" "$USER_HOME/.gemini/GEMINI.md"
        if [ ! -e "$USER_HOME/.gemini/settings.json" ] && [ ! -L "$USER_HOME/.gemini/settings.json" ]; then
          run_as_user install -m 600 "$USER_HOME/.public-dotfiles/local-ai/templates/gemini-settings.json" "$USER_HOME/.gemini/settings.json"
        fi
      ''}
        ${lib.optionalString (config.my.apps.coding-agents.enable or false) ''
        for identity in .hermes/SOUL.md; do
          if [ -d "$USER_HOME/$(dirname "$identity")" ]; then
            run_as_user ln -sfn "$WIKI_DIR/agents/SOUL.md" "$USER_HOME/$identity"
          fi
        done
      ''}
        run_as_user ln -sfn "$WIKI_DIR/hooks" "$USER_HOME/.claude/scripts"
        run_as_user ln -sfn "$WIKI_DIR/claude/commands" "$USER_HOME/.claude/commands"
        run_as_user ln -sfn "$WIKI_DIR/codex/hooks.json" "$USER_HOME/.codex/hooks.json"

        # The standalone skill owns voice; persisted configuration is confirmed during installation.
        if [ -f "$WIKI_DIR/.glados.config.yaml" ] && [ -x /run/current-system/sw/bin/glados-agent ]; then
          run_as_user mkdir -p "$USER_HOME/.local/bin" "$USER_HOME/.agents/skills"
          run_as_user ln -sfn /run/current-system/sw/bin/glados-agent "$USER_HOME/.local/bin/glados-agent"
          for agent_home in .agents .claude .hermes .gemini .openclaw .zeroclaw; do
            skill_link="$USER_HOME/$agent_home/skills/glados"
            if [ ! -d "$USER_HOME/$agent_home" ]; then
              continue
            fi
            if [ -L "$skill_link" ] && [ "$(readlink "$skill_link")" = "$WIKI_DIR/skills/glados" ]; then
              run_as_user ln -sfn "$WIKI_DIR/skills/agent-glados" "$skill_link"
            elif [ ! -e "$skill_link" ] && [ ! -L "$skill_link" ]; then
              run_as_user mkdir -p "$USER_HOME/$agent_home/skills"
              run_as_user ln -s "$WIKI_DIR/skills/agent-glados" "$skill_link"
            fi
          done
          for agent in codex claude-code hermes; do
            # The activation PATH is minimal; integrate.py resolves glados-agent with shutil.which.
            if integration_output=$(run_as_user env PATH="/run/current-system/sw/bin:$USER_HOME/.local/bin:$PATH" \
              ${pkgs.python3.withPackages (ps: [ps.pyyaml ps.jsonschema])}/bin/python3 \
              "$WIKI_DIR/skills/agent-glados/scripts/integrate.py" --vault "$WIKI_DIR" --agent "$agent" --apply --migrate-legacy 2>&1); then
              echo "  OK: GLaDOS $agent"
            else
              printf '%s\n' "$integration_output" >&2
              echo "GLaDOS integration pending for $agent" >&2
            fi
          done
        fi
      fi
    '';
  in {
    options.my.agentWiki = {
      enable = mkEnableOption "Sincronizar vault agent-wiki y cablear SOUL.md para agentes IA";
      githubTokenFile = mkOption {
        type = types.nullOr types.str;
        default = null;
        description = "Runtime GitHub token file for HTTPS vault access; never a store value.";
      };
      additionalUsers = mkOption {
        type = types.listOf (types.submodule {
          options = {
            user = mkOption {type = types.str;};
            home = mkOption {
              type = types.nullOr types.str;
              default = null;
            };
          };
        });
        default = [];
        description = "Additional interactive users receiving their own private agent vault.";
      };
      autoSync = {
        # El servicio de sync en background lo implementa darwinModules.agent-wiki-sync
        # (launchd macOS) o un futuro systemd module (Linux).
        enable = mkEnableOption "Sync periódico en background via launchd (macOS)";
        interval = mkOption {
          type = types.int;
          default = 300;
          description = "Intervalo de sync en segundos (default: 5 min)";
        };
      };
    };

    config = mkIf cfg.enable {
      environment.systemPackages = [pkgs.git];

      system.activationScripts =
        if isDarwin
        then {postActivation.text = lib.mkAfter (lib.concatMapStringsSep "\n" script targets);}
        else {
          agent-wiki-setup = {
            deps = ["stowDotfiles"] ++ lib.optional (cfg.githubTokenFile != null) "setupSecrets";
            text = lib.concatMapStringsSep "\n" script targets;
          };
        };
    };
  };
}
