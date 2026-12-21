{
  fetchurl,
  lib,
  stdenvNoCC,
  undmg,
}:
stdenvNoCC.mkDerivation (self: {
  pname = "FreeCAD";
  version = "26.3";
  src = fetchurl {
    url = "https://github.com/FreeCAD/FreeCAD/releases/download/${self.version}/FreeCAD_${self.version}-macOS15-arm64.dmg";
    hash = "sha256-rm5Q6sYegmt760hQL2EvereyjAMGp59ObJYl8Effu0I=";
  };
  sourceRoot = ".";
  nativeBuildInputs = [ undmg ];
  installPhase = ''
    runHook preInstall

    mkdir -p "$out/Applications"
    cp -r *.app "$out/Applications"

    runHook postInstall
  '';
  meta.platforms = lib.platforms.darwin;
})
