{ inputs, lib, config, pkgs, ... }:
{
  home = {
    packages = with pkgs; [
      gimp
      # old.gimpPlugins.gap
      # old.gimpPlugins.gmic
      # old.gimpPlugins.bimp
      # old.gimpPlugins.resynthesizer
    ];

    file = {
      splash = {
        enable = true;
        source = ./gimp-splash.png;
        target = ".config/GIMP/3.2/splashes/gimp-splash.png";
      };

      gimprc = {
        enable = true;
        source = ./gimprc;
        target = ".config/GIMP/3.2/gimprc";
      };

      shortcutsrc = {
        enable = true;
        source = ./shortcutsrc;
        target = ".config/GIMP/3.2/shortcutsrc";
        force = true;
      };

      toolrc = {
        enable = true;
        source = ./toolrc;
        target = ".config/GIMP/3.2/toolrc";
      };
    };
  };
}