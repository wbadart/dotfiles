{
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.wb.neovim;
in
{
  config = lib.mkIf (!cfg.disable) {
    programs.neovim = {
      withPython3 = true;
      plugins = with pkgs.vimPlugins; [
        Coqtail
      ];
    };
    home.packages = with pkgs; [
      rocq-core
      rocqPackages.rocqide-server
    ];
  };
}
