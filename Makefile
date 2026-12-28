# =========================================================
# TheMakunga Infrastructure - Centro de Operaciones
# =========================================================

# --- VARIABLES DE ENTORNO ---
TARGET_IP ?= 192.168.1.100
HOST ?= aperture-science
# Default address for aperture-science; TARGET_IP takes precedence for switching.
APERTURE_IP ?= aperture-science.local
# BUILD_HOST=builder@linux-builder para compilar en la VM de outer-heaven.
# Por defecto vacío → cada switch-* buildea en el propio destino (sin cross-compile).
BUILD_HOST ?=

.PHONY: all test coverage host-tree help install-nix bootstrap-darwin refresh-amgmt switch-outer-heaven switch-outer-heaven-fix switch-kanagawa switch-kanagawa-fix switch-motherbase switch-msf switch-steamdeck deploy-aperture switch-aperture deploy-black-mesa switch-black-mesa deploy-valve switch-valve deploy-motherbase build-host build-vm build-sd build-bootstrap build-installer-x86 deploy-x86 check fmt sops-common sops-host update update-nchat clean shell

all: ## Objetivo por defecto requerido por checkmake
	@echo "No default 'all' target configured. Please specify a target like 'switch-outer-heaven'."

refresh-amgmt: ## Save and synchronize amgmt before activation
	./.test/scripts/sync-amgmt.sh "$(HOME)/.vaults/amgmt"

test: ## Run local script regression tests
	python3 -m unittest discover -s .test/tests

coverage: ## Run script tests and report Python statement coverage
	python3 -m coverage erase
	python3 -m coverage run -m unittest discover -s .test/tests
	python3 -m coverage combine
	python3 -m coverage report

host-tree: ## Update the evaluated host inventory in README.md
	python3 .test/scripts/render-host-tree.py


help: ## Muestra este menú de ayuda
	@echo "========================================================="
	@echo " TheMakunga Infrastructure - Comandos Disponibles"
	@echo "========================================================="
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-25s\033[0m %s\n", $$1, $$2}'

# =========================================================
# 🚀 INSTALACIÓN INICIAL (BOOTSTRAP)
# =========================================================

install-nix: ## Instala Nix oficial (Determinate Systems) habilitando Flakes automáticamente
	@echo "=> Instalando Nix..."
	curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install

bootstrap-darwin: refresh-amgmt ## Primera instalación de Nix-Darwin en un Mac virgen. Uso: make bootstrap-darwin HOST=kanagawa
	@echo "=> Bootstrap inicial de Nix-Darwin para $(HOST)..."
	nix run nix-darwin -- switch --flake .#$(HOST)

# =========================================================
# 🍎 DESPLIEGUES MACOS (NIX-DARWIN)
# =========================================================

switch-outer-heaven: refresh-amgmt ## Aplica la configuración en outer-heaven (Mac Principal)
	@echo "=> Aplicando Nix-Darwin en outer-heaven..."
	git add -A
	darwin-rebuild build --flake .#outer-heaven
	sudo -H nix-env -p /nix/var/nix/profiles/system --set ./result
	sudo -H ./result/sw/bin/darwin-rebuild activate

switch-outer-heaven-fix: refresh-amgmt ## Bootstrap fix: switch sin nixos-hardware.cachix.org (401)
	@echo "=> Aplicando Nix-Darwin en outer-heaven (override substituters)..."
	git add -A
	darwin-rebuild build --flake .#outer-heaven \
		--option extra-substituters "https://devenv.cachix.org https://themakunga.cachix.org" \
		--option extra-trusted-public-keys "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw= themakunga.cachix.org-1:6G4uSeEclXBILBnmlbDsTAapL2vE0ndx4laL02AzzR0="
	sudo -H nix-env -p /nix/var/nix/profiles/system --set ./result
	sudo -H ./result/sw/bin/darwin-rebuild activate

switch-kanagawa: refresh-amgmt ## Aplica la configuración en kanagawa
	@echo "=> Aplicando Nix-Darwin en kanagawa..."
	git add -A
	darwin-rebuild build --flake .#kanagawa
	sudo -H nix-env -p /nix/var/nix/profiles/system --set ./result
	sudo -H ./result/sw/bin/darwin-rebuild activate

switch-kanagawa-fix: refresh-amgmt ## Bootstrap fix: switch sin nixos-hardware.cachix.org (401)
	@echo "=> Aplicando Nix-Darwin en kanagawa (override substituters)..."
	git add -A
	darwin-rebuild build --flake .#kanagawa \
		--option extra-substituters "https://devenv.cachix.org https://themakunga.cachix.org" \
		--option extra-trusted-public-keys "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw= themakunga.cachix.org-1:6G4uSeEclXBILBnmlbDsTAapL2vE0ndx4laL02AzzR0="
	sudo -H nix-env -p /nix/var/nix/profiles/system --set ./result
	sudo -H ./result/sw/bin/darwin-rebuild activate

# =========================================================
# 🐧 NIXOS DEPLOYMENTS (X86_64)
# =========================================================

MSF_TARGET = $(if $(filter file,$(origin TARGET_IP)),msf.local,$(TARGET_IP))

switch-msf: refresh-amgmt ## Switch msf over SSH. Usage: make switch-msf [TARGET_IP=msf.local]
	@echo "=> Switching msf at $(MSF_TARGET)..."
	nix run nixpkgs#nixos-rebuild -- switch \
	  --flake .#msf \
	  --target-host "root@$(MSF_TARGET)" \
	  --build-host "$(or $(BUILD_HOST),root@$(MSF_TARGET))" \
	  --no-reexec

switch-steamdeck: refresh-amgmt ## Aplica la configuración en steamdeck
	@echo "=> Aplicando NixOS en steamdeck..."
	git add -A
	sudo nixos-rebuild switch --flake .#steamdeck

# =========================================================
# 🍓 DESPLIEGUES REMOTOS (RASPBERRY PI - AARCH64)
# =========================================================
# deploy-*  → Instalación inicial desde imagen bootstrap (nixos-anywhere + disko)
#             Requiere que el Pi esté corriendo el bootstrap SD, NO el sistema final.
# switch-*  → Actualización de un sistema ya instalado (nixos-rebuild, sin reparticionar)
#             Build en el destino por defecto — sin cross-compile.
#             En outer-heaven: BUILD_HOST=builder@linux-builder para usar la VM.

deploy-aperture: refresh-amgmt ## [INICIAL] Instala aperture-science vía nixos-anywhere (desde bootstrap SD). Uso: make deploy-aperture [TARGET_IP=192.168.x.x]
	@echo "=> Instalación inicial de aperture-science en $(or $(TARGET_IP),$(APERTURE_IP)) (bootstrap → NVMe)..."
	git add -A
	./.test/scripts/deploy.sh $(or $(TARGET_IP),$(APERTURE_IP)) .#aperture-science

APERTURE_TARGET = $(if $(filter file,$(origin TARGET_IP)),$(APERTURE_IP),$(TARGET_IP))

switch-aperture: refresh-amgmt ## Switch aperture-science over SSH. Usage: make switch-aperture [TARGET_IP=aperture-science.local]
	@echo "=> Switching aperture-science at $(APERTURE_TARGET)..."
	nix run nixpkgs#nixos-rebuild -- switch \
	  --flake .#aperture-science \
	  --target-host "root@$(APERTURE_TARGET)" \
	  --build-host "$(or $(BUILD_HOST),root@$(APERTURE_TARGET))" \
	  --use-substitutes \
	  --no-reexec

build-installer-x86: ## Genera ISO de instalación x86_64 con llaves SSH pre-cargadas. Flashear a USB para bare metal. Uso: make build-installer-x86
	@echo "=> Generando ISO de instalación x86_64..."
	git add -A
	nix build .#nixosConfigurations.linux-bootstrap.config.system.build.isoImage
	@echo "=> ISO en ./result/iso/ — flashear con: sudo dd if=\$$(ls result/iso/*.iso) of=/dev/sdX bs=4M status=progress"

deploy-x86: ## [SMART] Detecta SO y despliega x86_64. NixOS→nixos-rebuild, Linux→nixos-anywhere+kexec. Uso: make deploy-x86 HOST=motherbase TARGET_IP=x.x.x.x
	@echo "=> Deploy inteligente de $(HOST) en $(TARGET_IP)..."
	@chmod +x .test/scripts/deploy-linux.sh
	@./.test/scripts/deploy-linux.sh $(HOST) $(TARGET_IP)

build-bootstrap: ## Genera la imagen SD de instalación inicial (aperture-bootstrap)
	@echo "=> Generando imagen de Bootstrap para Raspberry Pi 5..."
	git add -A
	make build-sd HOST=aperture-bootstrap

deploy-black-mesa: ## [INICIAL] Instala black-mesa (Pi Zero/3) vía nixos-anywhere. Uso: make deploy-black-mesa TARGET_IP=192.168.x.x
	@echo "=> Instalación inicial de black-mesa en $(TARGET_IP)..."
	git add -A
	./.test/scripts/deploy.sh $(TARGET_IP) .#black-mesa

switch-black-mesa: refresh-amgmt ## [UPDATE] Actualiza black-mesa en ejecución vía nixos-rebuild. Uso: make switch-black-mesa TARGET_IP=192.168.x.x
	@echo "=> Actualizando black-mesa en $(TARGET_IP)..."
	git add -A
	nix run nixpkgs#nixos-rebuild -- switch \
	  --flake .#black-mesa \
	  --target-host root@$(TARGET_IP) \
	  --build-host $(or $(BUILD_HOST),root@$(TARGET_IP))

deploy-valve: ## [INICIAL] Instala valve (Pi 5) vía nixos-anywhere. Uso: make deploy-valve TARGET_IP=192.168.x.x
	@echo "=> Instalación inicial de valve en $(TARGET_IP)..."
	git add -A
	./.test/scripts/deploy.sh $(TARGET_IP) .#valve

switch-valve: refresh-amgmt ## [UPDATE] Actualiza valve en ejecución vía nixos-rebuild. Uso: make switch-valve TARGET_IP=192.168.x.x
	@echo "=> Actualizando valve en $(TARGET_IP)..."
	git add -A
	nix run nixpkgs#nixos-rebuild -- switch \
	  --flake .#valve \
	  --target-host root@$(TARGET_IP) \
	  --build-host $(or $(BUILD_HOST),root@$(TARGET_IP))

# ==========================================
# 🌍 DESPLIEGUE REMOTO X86_64
# ==========================================

# Keep other targets' legacy default while honoring explicit TARGET_IP overrides.
MOTHERBASE_TARGET = $(if $(filter file,$(origin TARGET_IP)),motherbase.local,$(TARGET_IP))

switch-motherbase: refresh-amgmt ## Switch motherbase over SSH. Usage: make switch-motherbase TARGET_IP=motherbase.local
	@echo "=> Switching motherbase at $(MOTHERBASE_TARGET)..."
	nix run nixpkgs#nixos-rebuild -- switch \
	  --flake .#motherbase \
	  --target-host "root@$(MOTHERBASE_TARGET)" \
	  --build-host "$(or $(BUILD_HOST),root@$(MOTHERBASE_TARGET))" \
	  --no-reexec

deploy-motherbase: switch-motherbase ## Compatibility alias for switch-motherbase

# =========================================================
# 🧪 PRUEBAS Y CONSTRUCCIÓN (TESTING)
# =========================================================

build-host: ## Compila la configuración de un host SIN aplicarla. Uso: make build-host HOST=motherbase
	@echo "=> Compilando la configuración para $(HOST)..."
	git add -A
	nix build .#nixosConfigurations.$(HOST).config.system.build.toplevel

build-vm: ## Levanta una VM efímera de un host NixOS para pruebas. Uso: make build-vm HOST=motherbase
	@echo "=> Construyendo y ejecutando VM para $(HOST)..."
	git add -A
	nix build .#nixosConfigurations.$(HOST).config.system.build.vm
	./result/bin/run-$(HOST)-vm

build-sd: ## Genera la imagen .img genérica (SD/USB) para un host Pi. Uso: make build-sd HOST=aperture-science
	@echo "=> Generando imagen SD para $(HOST)..."
	nix build .#nixosConfigurations.$(HOST).config.system.build.sdImage
	@echo "=> Imagen construida en ./result/sd-image/"

# =========================================================
# 🔐 GESTIÓN DE SECRETOS (SOPS)
# =========================================================

sops-common: ## Edita los secretos comunes (ej. WiFi, Tokens compartidos)
	@echo "=> Abriendo assets/secrets/common.yaml..."
	sops assets/secrets/common.yaml

sops-host: ## Edita los secretos de un host específico. Uso: make sops-host HOST=motherbase
	@echo "=> Abriendo secretos de $(HOST)..."
	sops assets/secrets/hosts/$(HOST).yaml

sops-update: ## Actualiza las llaves criptográficas de todos los archivos SOPS (tras agregar un nuevo host/usuario)
	@echo "=> Actualizando llaves en todos los secretos..."
	find assets/secrets -type f -name "*.yaml" -exec sops updatekeys -y {} \;

# =========================================================
# 🧹 MANTENIMIENTO Y QA
# =========================================================

check: ## Ejecuta los pre-commits y evalúa la sintaxis del Flake
	@echo "=> Validando sintaxis y pre-commits..."
	pre-commit run --all-files
	nix flake check

fmt: ## Fuerza el formateo de todo el código Nix usando Alejandra
	@echo "=> Formateando archivos Nix..."
	nix fmt

update: ## Actualiza las dependencias en flake.lock (nixpkgs, home-manager, etc.)
	git add -A
	@git diff --cached --quiet || git commit -m "chore: auto - $$(date '+%Y-%m-%d %H:%M:%S') - save changes"
	@echo "=> Actualizando Flake Inputs..."
	nix flake update
	$(MAKE) update-nchat
	git add flake.lock packages/nchat/package.nix
	@git diff --cached --quiet || git commit -m "chore: auto - $$(date '+%Y-%m-%d %H:%M:%S') - update packages"

update-nchat: ## Update nchat to its latest upstream release
	nix run --inputs-from . nixpkgs#nix-update -- --flake --subpackage libcgowm --override-filename packages/nchat/package.nix --build nchat

clean: ## Recolecta basura y optimiza el Nix Store
	@echo "=> Vaciando papelera de Nix..."
	sudo nix-collect-garbage -d
	nix-collect-garbage -d
	nix store optimise

shell: ## Entra al entorno de desarrollo definido en devShell.nix
	nix develop
