{ pkgs ? import <nixpkgs> {} }:
(with pkgs.eclipses; eclipseWithPlugins {
  eclipse = eclipse-java;
  plugins = let
    wolipsRepo = "https://wocommunity.github.io/wolips/repository";

    findFirst = f: list: (builtins.elemAt (builtins.filter f list) 0);

    getProp = el: name: (findFirst (prop: prop."@name" == name) el.properties.property)."@value";

    toSri = hash: builtins.convertHash {
      hashAlgo = "sha256";
      hash = hash;
      toHashFormat = "sri";
    };

    nameArtifact = artifact: "${artifact."@id"}_${artifact."@version"}";
    fetchArtifact = from: artifact: pkgs.fetchurl {
      url = "${wolipsRepo}/${from}/${nameArtifact artifact}.jar";
      hash = toSri (getProp artifact "download.checksum.sha-256");
    };

    artifacts = (builtins.fromJSON (builtins.readFile (
      import ./artifacts.nix { inherit pkgs; }
    ))).repository.artifacts.artifact;
    feature = findFirst (artifact: artifact."@classifier" == "org.eclipse.update.feature") artifacts;
  in [
    (plugins.buildEclipsePlugin {
      name = nameArtifact feature;
      srcFeature = fetchArtifact "features" feature;
      srcPlugins = map (fetchArtifact "plugins") (
        builtins.filter (artifact: artifact."@classifier" == "osgi.bundle") artifacts
      );
    })
  ];
})