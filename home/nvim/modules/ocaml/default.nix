{
  config,
  lib,
  pkgs,
  ...
}:
lib.mkIf (!config.wb.neovim.disable) {
  programs.neovim = {
    initLua = ''
      vim.lsp.enable 'ocaml_lsp'
    '';
    plugins = [
      (pkgs.vimUtils.buildVimPlugin {
        name = "ocaml";
        src = ./.;
      })
    ];
  };

  home.packages = with pkgs.ocamlPackages; [
    ocaml-lsp
    ocamlformat
  ];
}
