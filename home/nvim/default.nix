{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.wb.neovim;
in
{
  imports = [
    ./modules/haskell
    ./modules/lua
    ./modules/misc
    ./modules/nix
    ./modules/ocaml
    ./modules/orgmode.nix
    ./modules/rocq.nix
  ];

  options.wb.neovim.disable =
    let
      inherit (lib) types;
    in
    lib.mkOption {
      type = types.bool;
      default = false;
      example = true;
      description = "Whether to disable neovim";
    };

  config = lib.mkIf (!cfg.disable) {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      initLua = builtins.readFile ./init.lua;
      viAlias = true;
      vimAlias = true;
      vimdiffAlias = true;
      withPython3 = lib.mkDefault false;
      withRuby = false;

      plugins = with pkgs.vimPlugins; [
        catppuccin-nvim
        fzf-lua
        nvim-treesitter.withAllGrammars
        nvim-web-devicons
        oil-nvim
        vim-fugitive
        vim-gitgutter
        vim-repeat
        vim-surround
        vim-unimpaired
        which-key-nvim

        (pkgs.vimUtils.buildVimPlugin {
          name = "auto-dark-mode.nvim";
          src = pkgs.fetchFromGitHub {
            repo = "auto-dark-mode.nvim";
            owner = "f-person";
            rev = "main";
            sha256 = "sha256-xBpdk0D2LauLJoktw/vQfvic07NsKaBDeL8KAl4KE7s=";
          };
        })
      ];
    };

    # fzf-lua dependencies
    programs.bat.enable = true;
    programs.delta.enable = true;
    programs.fd.enable = true;
    programs.fzf.enable = true;
    programs.ripgrep.enable = true;
  };
}
