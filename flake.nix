{
  description = "Koi apps (koifolio, ...) packaged from their GitHub releases";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      # The releases ship a Linux build for x86_64 only.
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system} = {
        koifolio = pkgs.callPackage ./pkgs/koifolio.nix { };
      };
    };
}
