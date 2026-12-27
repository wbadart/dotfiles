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
      plugins = with pkgs.vimPlugins; [
        coq-lsp-nvim
        (pkgs.vimUtils.buildVimPlugin {
          name = "coq-syntax";
          src = pkgs.fetchFromGitHub {
            repo = "coq-syntax";
            owner = "vim-scripts";
            rev = "master";
            sha256 = "sha256-uL2RWS7uyHr0I+QxJlU+/9rG+hBn0SBB1jh0IO7uhww=";
          };
        })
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
        vim.api.nvim_create_autocmd('FileType', {
          pattern = { 'coq' },
          callback = function()
            vim.o.shiftwidth = 2
            vim.cmd 'syntax on'
          end,
        })
      '';
    };
    home.packages = with coqPkgs; [
      coq
      coq-lsp
    ];
  };
}
