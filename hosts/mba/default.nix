let
  inputs = import ../../npins;
in
{ config, ... }:
{
  imports = [ (import ../../darwin inputs) ];
  environment.darwinConfig = "${config.users.users.will.home}/Documents/Projects/dotfiles/hosts/mba.nix";

  users.users.will = {
    name = "will";
    home = "/Users/will";
    openssh.authorizedKeys.keyFiles = [
      ./id_ed25519.pub
    ];
  };

  home-manager = {
    users.will = { pkgs, ... }: {
      imports = [ (import ../../home inputs) ];
      wb.herdr.enable = true;
      wb.secrets.enable = true;
      home.packages = with pkgs; with local; [
        InstantSpaceSwitcher
        brave
        freecad-bin
        kdeconnect
        openscad
        signal-desktop
      ];
      home.sessionSearchVariables.MANPATH = [
        "${pkgs.nix.man}/share/man"
      ];
      home.stateVersion = "26.05";
    };
  };

  system.stateVersion = 6;
  nix.enable = false; # Using Determinate
}
