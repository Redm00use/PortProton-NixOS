{
  description = "PortProton — Wine/Proton game launcher for NixOS";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
    let
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages = {
        portproton = pkgs.callPackage ./pkgs/portproton/package.nix { };
        default = self.packages.${system}.portproton;
      };

      overlays.default = final: prev: {
        portproton = final.callPackage ./pkgs/portproton/package.nix { };
      };
    });
}
