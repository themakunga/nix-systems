# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# =========================================================
{self, ...}: let
  inherit (self.lib) mkAppModule;
  inherit (self.inputs) secrets; # <--- ¡AGREGA ESTA LÍNEA!
in {
  flake.applicationModules.tailscale = {
    core = mkAppModule "tailscale-core" "Tailscale Core Daemon and CLI" {
      meta = {
        lib,
        pkgs,
        ...
      }: {
        level = "system";
        packages = lib.optional pkgs.stdenv.hostPlatform.isDarwin pkgs.tailscale;
      };
      sysConfig = {
        config,
        lib,
        options,
        ...
      }: let
        inherit (lib) mkForce optionalAttrs mkMerge mkIf;
        isLinux = options ? system.nixos;
        isDarwin = options ? system.darwin;
      in
        mkMerge [
          {
            services.tailscale.enable = mkIf isDarwin (mkForce false);
          }
          (optionalAttrs isLinux {
            sops.secrets."tailscale/auth_token" = {
              sopsFile = "${secrets.outPath}/common.yaml";
            };
            services.tailscale = {
              enable = true;
              authKeyFile = config.sops.secrets."tailscale/auth_token".path;
            };
            networking.firewall = {
              trustedInterfaces = ["tailscale0"];
              allowedUDPPorts = [config.services.tailscale.port];
              checkReversePath = "loose";
            };
          })
        ];
    };

    gui = mkAppModule "tailscale-gui" "Tailscale GUI App" {
      meta = {
        pkgs,
        lib,
        options,
        ...
      }: let
        isLinux = options ? system.nixos;
      in {
        level = "system";
        packages = lib.optionals isLinux [pkgs.trayscale];
        casks = ["tailscale-app"];
      };
      sysConfig = {};
    };
  };
}
