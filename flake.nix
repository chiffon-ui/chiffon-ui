{
  description = "Development environment for chiffon monorepo";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          name = "node-dev-environment";

          packages = [
            # Node.js and PNPM
            pkgs.nodejs_22
            pkgs.nodePackages.pnpm

            # Development utilities
            pkgs.git
            pkgs.git-filter-repo
          ];
        };
      }
    );
}
