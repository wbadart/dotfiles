{
  nix-tree,
  writeShellApplication,
}:
writeShellApplication {
  name = "hm-deps.sh";
  runtimeInputs = [ nix-tree ];
  text = ''
    d() {
      local attr=$1; shift
      nix eval --impure "$@" --expr '
    let
      pins = import ./npins;
      pkgs = import pins.nixpkgs { };
      darwin = import pins.nix-darwin {
        inherit pkgs;
        nixpkgs = pins.nixpkgs;
        system = "aarch64-darwin";
        configuration = import ./hosts/mba;
      };
    in darwin.'"$attr"
    }
    TOP_DRV=$(d config.home-manager.users.will.home.activationPackage.drvPath --raw)
    TOP=$(nix-store --realise "$TOP_DRV")
    nix-tree "$TOP"
  '';
}
