{
  description = "Inferno214221's System Flake";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.11";
    nixpkgs-ff.url = "nixpkgs/nixos-25.11";
    nixpkgs-old.url = "nixpkgs/nixos-22.05";
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";

    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    grub2-themes.url = "github:vinceliuice/grub2-themes";

    mine = {
      url = "github:inferno214221/my-pkgs";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    nixpkgs-ff,
    nixpkgs-old,
    nixpkgs-unstable,
    nix-vscode-extensions,
    home-manager,
    fenix,
    grub2-themes,
    mine
  }:
  let
    system = "x86_64-linux";

    pkgs = import nixpkgs {
      inherit system;
      config = {
        allowUnfree = true;
        permittedInsecurePackages = [
          "idea-oss-2025.3.4"
        ];
      };
    };

    # replaceInDesktop = import ./util/replace-in-desktop.nix { inherit pkgs; };

    overlay-versions = final: prev: {
      old = import nixpkgs-old {
        inherit system;
        config.allowUnfree = true;
      };

      ff = import nixpkgs-ff {
        inherit system;
      };

      unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
        overlays = [ nix-vscode-extensions.overlays.default ];
      };

      mine = mine.packages."${system}";
    };

    overlay-desktop-entires = import ./overlays/desktop-entries.nix;
    overlay-old-gnome = import ./overlays/old-gnome.nix;
    overlay-pkg-tweaks = import ./overlays/pkg-tweaks.nix;
  in {
    nixosConfigurations = {
      nixos = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit system; };
        modules = [
          ({ ... }: { nixpkgs.overlays = [
            overlay-versions
            overlay-desktop-entires
            overlay-pkg-tweaks
          ]; })
          ./system
          grub2-themes.nixosModules.default
        ];
      };
    };
    homeConfigurations = {
      "inferno214221" = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        modules = [
          ({ ... }: { nixpkgs.overlays = [
            overlay-versions
            overlay-desktop-entires
            overlay-old-gnome
            overlay-pkg-tweaks
            nix-vscode-extensions.overlays.default
            fenix.overlays.default
          ]; })
          ./home
        ];
      };
    };
  };
}
