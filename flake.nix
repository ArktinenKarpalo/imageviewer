{
  description = "A Qt6-based viewer for images, implemented in C++";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };

  outputs =
    { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      packages.x86_64-linux.default = pkgs.stdenv.mkDerivation {
        pname = "imageviewer";
        version = "0.0.1";
        src = ./.;

        nativeBuildInputs = with pkgs; [
          cmake
          qt6.wrapQtAppsHook
        ];

        buildInputs = with pkgs; [
          qt6.qtbase
        ];
      };

      devShells.x86_64-linux.default = pkgs.mkShell rec {
        name = "imageviewer";
        inputsFrom = [ self.packages.x86_64-linux.default ];
      };
    };
}
