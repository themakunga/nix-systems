# =========================================================
# Archivo de Configuración de NixOS / Home Manager
# Repositorio: TheMakunga Infrastructure
# Módulo auto-gestionado.
# =========================================================
# Update the upstream release and its source and Go hashes with make update-nchat.
{
  lib,
  stdenv,
  buildGoModule,
  fetchFromGitHub,
  replaceVars,
  file,
  ncurses,
  openssl,
  readline,
  sqlite,
  zlib,
  cmake,
  gperf,
  withWhatsApp ? true,
}: let
  version = "5.21.36";

  src = fetchFromGitHub {
    owner = "d99kris";
    repo = "nchat";
    tag = "v${version}";
    hash = "sha256-qIqoiIz2DV9hPAKb6PW7P5vlO1yUwU5Y4iClhU6gMvA=";
  };

  libcgowm = buildGoModule {
    pname = "nchat-wmchat-libcgowm";
    inherit version src;
    sourceRoot = "${src.name}/lib/wmchat/go";
    vendorHash = "sha256-QpSunh0PxLXTg+6TXIV7t2kzff895v99WUtnZqMMCDA=";

    buildPhase = ''
      runHook preBuild
      mkdir -p $out/
      go build -o $out/ -buildmode=c-archive
      mv $out/go.a $out/libcgowm.a
      ln -s $out/libcgowm.a $out/libref-cgowm.a
      mv $out/go.h $out/libcgowm.h
      runHook postBuild
    '';
  };
in
  stdenv.mkDerivation {
    pname = "nchat";
    inherit version src;

    patches = [
      (replaceVars ./go-libs-build.patch {inherit libcgowm;})
      ./fix-darwin.patch
    ];

    postPatch = lib.optionalString stdenv.isDarwin ''
      substituteInPlace lib/ncutil/ext/clip/CMakeLists.txt \
        --replace-fail 'if(OS_VERSION VERSION_GREATER_EQUAL "10.10.0")' 'if(APPLE)'
    '';

    nativeBuildInputs = [cmake gperf libcgowm];

    buildInputs = [file ncurses openssl readline sqlite zlib];

    cmakeFlags = [
      (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
      (lib.cmakeFeature "TD_GIT_COMMIT_HASH" "unknown")
      (lib.cmakeBool "HAS_WHATSAPP" withWhatsApp)
    ];

    passthru.libcgowm = libcgowm;

    meta = {
      description = "Terminal-based chat client with support for Telegram and WhatsApp";
      changelog = "https://github.com/d99kris/nchat/releases/tag/v${version}";
      homepage = "https://github.com/d99kris/nchat";
      license = lib.licenses.mit;
      mainProgram = "nchat";
      platforms = lib.platforms.unix;
    };
  }
