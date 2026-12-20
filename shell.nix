{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShellNoCC {
  packages = [ pkgs.hugo pkgs.git pkgs.go pkgs.dart-sass ];
}
