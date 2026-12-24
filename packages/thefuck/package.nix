# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
{pkgs}:
pkgs.python311Packages.buildPythonApplication rec {
  pname = "thefuck";
  version = "3.32";
  pyproject = true;
  src = pkgs.fetchPypi {
    inherit pname version;
    hash = "sha256-l2dAuapTZyb6I8rcmhC/RX6S4zWQHGH8/5FSyESFrD0=";
  };
  build-system = [pkgs.python311Packages.setuptools];
  dependencies = with pkgs.python311Packages; [decorator psutil pyte pyyaml six colorama];
  pythonImportsCheck = ["thefuck"];
}
