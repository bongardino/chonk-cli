{
  description = "chonk CLI by CircleCI";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages = {
          default = self.packages.${system}.chonk;

          chonk = pkgs.callPackage ./pkgs/chonk { };
        };

        apps = {
          default = self.apps.${system}.chonk;

          chonk = {
            type = "app";
            program = "${self.packages.${system}.chonk}/bin/chonk";
          };
        };

        # Development shell
        devShells.default = pkgs.mkShell {
          buildInputs = [ self.packages.${system}.chonk ];
        };
      }
    );
}
