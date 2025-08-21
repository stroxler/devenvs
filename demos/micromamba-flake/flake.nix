{
  description = "A simple flake for python and music";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/release-24.05";
    flake-utils.url = "github:numtide/flake-utils";
    # nixpkgs_u.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.micromamba = pkgs.mkShell {
          buildInputs = [
            pkgs.micromamba
          ];
        };
        devShell = self.devShells.${system}.micromamba;
       });
}
