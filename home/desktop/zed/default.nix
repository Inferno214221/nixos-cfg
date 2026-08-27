{ inputs, lib, config, pkgs, ... }: {
  programs.zed-editor = {
    enable = true;
    package = pkgs.unstable.zed-editor-fhs;

    mutableUserKeymaps = false;
    userKeymaps = (import ./keymap.nix {});

    mutableUserSettings = false;
    userSettings = (import ./settings.nix {});

    themes = (import ./themes.nix {});

    extraPackages = with pkgs; [
      rust-analyzer-nightly
    ];
  };
}
