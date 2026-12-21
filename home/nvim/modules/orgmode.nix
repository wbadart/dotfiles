{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) literalExpression mkOption types;
  cfg = config.wb.neovim;
in
{
  options.wb.neovim.orgmode = {
    orgDir = mkOption {
      type = types.externalPath;
      default = "${config.xdg.userDirs.documents}/Org";
      defaultText = literalExpression "\${config.xdg.userDirs.documents}/Org";
      description = "Root directory of org notebook";
    };
    orgCaptureFile = mkOption {
      type = types.externalPath;
      default = "${cfg.orgmode.orgDir}/TODO.org";
      defaultText = literalExpression "\${config.wb.neovim.orgmode.orgDir}/TODO.org";
      description = "Default capture file";
    };
  };

  config = lib.mkIf (!cfg.disable) {
    programs.neovim = {
      plugins = with pkgs.vimPlugins; [
        orgmode
      ];
      initLua = ''
        require('orgmode').setup({
          org_agenda_files = '${cfg.orgmode.orgDir}/**/*',
          org_default_notes_file = '${cfg.orgmode.orgCaptureFile}',
        })
        vim.lsp.enable('org')
      '';
    };
  };
}
