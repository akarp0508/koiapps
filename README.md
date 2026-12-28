# koiapps

A Nix flake with the koi apps, packaged from their GitHub releases (nothing is compiled):

- `koifolio`: [koifolio](https://github.com/akarp0508/koifolio), a portfolio tracker that runs fully locally.

## Use

Try one: `nix run github:akarp0508/koiapps#koifolio`.

In a NixOS flake:

```nix
inputs.koiapps = {
  url = "github:akarp0508/koiapps";
  inputs.nixpkgs.follows = "nixpkgs";
};
# then, in a module:
environment.systemPackages = [ inputs.koiapps.packages.x86_64-linux.koifolio ];
```

## Update an app

Bump `version` in `pkgs/<app>.nix` and set `hash` to the new release's AppImage: `nix hash file --sri <file>` on the downloaded AppImage, or build once with a wrong hash and copy the one Nix reports.
