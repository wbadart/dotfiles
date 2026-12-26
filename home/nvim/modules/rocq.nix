{
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.wb.neovim;
  coqPkgs = pkgs.stable.coqPackages;
  ocamlSiteLib = lib.makeSearchPath "lib/ocaml/${coqPkgs.coq.ocamlPackages.ocaml.version}/site-lib" [
    coqPkgs.coq-lsp
  ];
in
{
  config = lib.mkIf (!cfg.disable) {
    programs.neovim = {
      withPython3 = true;
      plugins = with pkgs.vimPlugins; [
        coq-lsp-nvim
      ];
      initLua = ''
        vim.cmd [[
          let g:loaded_coqtail = 1
          let g:coqtail#supported = 0
        ]]
        require'coq-lsp'.setup {
          lsp = {
            cmd = { 'coq-lsp', '--ocamlpath', '${ocamlSiteLib}' },
          },
        }
      '';
    };
    home.packages = with coqPkgs; [
      coq
      coq-lsp
    ];
  };
}
