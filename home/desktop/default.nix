inputs:
{ lib, ... }:
{
  imports = [
    (import ./calibre.nix inputs)
    ./firefox.nix
    ./ghostty.nix
    ./keepass.nix
    ./rectangle.nix
  ];

  options.wb.desktop.disable =
    let
      inherit (lib) types;
    in
    lib.mkOption {
      type = types.bool;
      default = false;
      example = true;
      description = "Whether to disable desktop-related modules";
    };
}
