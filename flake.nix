{
  description = "Home Assistant custom component: Audiobookshelf";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      # pkgs.home-assistant-custom-components.audiobookshelf
      overlays.default = final: prev: {
        home-assistant-custom-components = prev.home-assistant-custom-components // {
          audiobookshelf = final.callPackage ./nix/package.nix { };
        };
      };

      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          audiobookshelf = pkgs.callPackage ./nix/package.nix { };
          default = self.packages.${system}.audiobookshelf;
        }
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
    };
}
