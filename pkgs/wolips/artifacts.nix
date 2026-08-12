{ pkgs ? import <nixpkgs> {} }:
pkgs.stdenv.mkDerivation {
  name = "wolips-artifacts-json";

  buildInput = with pkgs; [
    jdk21
    python314Packages.xmljson
  ];

  src = pkgs.fetchurl {
    url = "https://wocommunity.github.io/wolips/repository/artifacts.jar";
    hash = "sha256-WnRaWFhvGvmfkb54gV8cVnKR7hv9BCWF1oLKaWVh8GU=";
  };

  dontUnpack = true;

  dontBuild = true;

  installPhase = ''
    ${pkgs.jdk21}/bin/jar xf $src artifacts.xml
    ${pkgs.python314Packages.xmljson}/bin/xml2json artifacts.xml -d badgerfish -o $out
  '';
}