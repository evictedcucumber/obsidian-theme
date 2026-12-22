{
  description = "Custom Dracula Obsidian theme";

  inputs = {
    my-nixpkgs.url = "github:evictedcucumber/nixpkgs";
    nixpkgs.follows = "my-nixpkgs/nixpkgs";
  };

  outputs =
    { self, nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [
            pkgs.dart-sass
            pkgs.just
            pkgs.lefthook
            pkgs.nixfmt
            pkgs.prettier
          ];
          shellHook = "lefthook install >/dev/null";
        };
      });

      packages = forAllSystems (pkgs: {
        default = pkgs.stdenvNoCC.mkDerivation {
          pname = "custom-dracula";
          version = (builtins.fromJSON (builtins.readFile ./manifest.json)).version;
          src = ./.;
          nativeBuildInputs = [
            pkgs.dart-sass
            pkgs.just
          ];
          buildPhase = ''
            just build
          '';
          installPhase = ''
            mkdir -p $out
            cp theme.css manifest.json $out/
          '';
          meta.license = pkgs.lib.licenses.gpl3Only;
        };
      });

      formatter = forAllSystems (pkgs: pkgs.nixfmt);
    };
}
