{ pkgs ? import <nixpkgs> {} }:
pkgs.stdenv.mkDerivation {
  name = "wolips-artifacts-json";

  buildInput = with pkgs; [
    jdk21
    python314Packages.xmljson
  ];

  src = pkgs.fetchurl {
    url = "https://wocommunity.github.io/wolips/repository/artifacts.jar";
    hash = "sha256-/nFFvRyBa9gqZudl6iAJR9Rx8ugyRoQAwws4HF/SRaU=";
  };

  dontUnpack = true;

  dontBuild = true;

  installPhase = ''
    ${pkgs.jdk21}/bin/jar xf $src artifacts.xml
    ${pkgs.python314Packages.xmljson}/bin/xml2json artifacts.xml -d badgerfish -o $out
  '';
}