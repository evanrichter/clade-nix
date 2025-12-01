{
  pkgs ? import <nixpkgs> { },
}:
rec {
  clade = pkgs.callPackage ./clade.nix { inherit copper; };
  copper = pkgs.callPackage ./copper.nix { };
}
