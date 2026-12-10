# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{
  pkgs,
  lib,
  self,
}: let
  extractModules = x:
    if lib.isFunction x
    then [x]
    else if lib.isAttrs x
    then
      if x ? options || x ? config || x ? imports
      then [x]
      else if x ? type && x.type == "derivation"
      then []
      else if x ? outPath
      then []
      else lib.concatMap extractModules (lib.attrValues x)
    else [];

  appModules = extractModules (self.applicationModules or {});
in
  self.lib.docsBuilder pkgs appModules
