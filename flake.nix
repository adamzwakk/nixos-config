{
    inputs = {
        stable.url = "github:nixos/nixpkgs/release-25.11";
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

        nixos-hardware.url = "github:nixos/nixos-hardware";

        disko = {
            url = "github:nix-community/disko/latest";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        home-manager = {
            url = "github:nix-community/home-manager/master";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        plasma-manager = {
            url = "github:nix-community/plasma-manager";
            inputs.nixpkgs.follows = "nixpkgs";
            inputs.home-manager.follows = "home-manager";
        };

        # Mostly used for FF extensions
        nur = {
            url = "github:nix-community/NUR";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        # Secret keeping
        sops-nix = {
            url = "github:Mic92/sops-nix";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        # Styling rules at a global level
        stylix = {
            url = "github:danth/stylix";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        # An easier way to config nvim
        # nixvim = {
        #     url = "github:nix-community/nixvim";
        #     inputs.nixpkgs.follows = "nixpkgs";
        # };
        nvf = {
          url = "github:NotAShelf/nvf";
          inputs.nixpkgs.follows = "nixpkgs";
        };

        # Helpful rust bundles
        # rust-overlay = {
        #     url = "github:oxalica/rust-overlay";
        #     inputs.nixpkgs.follows = "nixpkgs";
        # };

        # Secure Boot
        lanzaboote = {
          url = "github:nix-community/lanzaboote/v1.1.0";

          # Optional but recommended to limit the size of your system closure.
          inputs.nixpkgs.follows = "nixpkgs";
          # inputs.rust-overlay.follows = "rust-overlay"; # because of https://github.com/nix-community/lanzaboote/issues/485
        };

        # swww.url = "github:LGFae/swww";
        spotify-player.url = "github:aome510/spotify-player";

        noctalia.url = "github:noctalia-dev/noctalia/cachix";
        luciole.url = "github:noctalia-dev/luciole/cachix";
        umbriel.url = "github:noctalia-dev/umbriel/cachix";

        vpn-confinement.url = "github:Maroka-chan/VPN-Confinement";
        nixarr = {
          url = "github:nix-media-server/nixarr";
          inputs.vpnconfinement.follows = "vpn-confinement";
        };

        comfyui-nix.url = "github:utensils/comfyui-nix";
    };

    outputs = { self, nixpkgs, sops-nix, nixos-hardware, disko, comfyui-nix, ... }@inputs: let
      system = "x86_64-linux";
      pkgs = import nixpkgs { 
        inherit system;
        config.allowUnfree = true;
      };
    in {
      nixosConfigurations = {
        TKF13 = nixpkgs.lib.nixosSystem { ## Framework Laptop
          system = "x86_64-linux";
          modules = [
            disko.nixosModules.disko
            ./modules/system
            ./modules/system/hosts/TKF13
          ];

          specialArgs.flake-inputs = inputs;
        };

        ZwakkTower = nixpkgs.lib.nixosSystem { ## Main Tower
          system = "x86_64-linux";
          modules = [
            ./modules/system
            ./modules/system/hosts/ZwakkTower
          ];

          specialArgs.flake-inputs = inputs;
        };

        Enzo = nixpkgs.lib.nixosSystem { ## AI Box
          system = "x86_64-linux";
          modules = [
            disko.nixosModules.disko
            ./modules/system
            ./modules/system/hosts/Enzo
            { nixpkgs.overlays = [ comfyui-nix.overlays.default ]; }
          ];

          specialArgs.flake-inputs = inputs;
        };
      };

      packages.${system} = pkgs.lib.packagesFromDirectoryRecursive {
        callPackage = pkgs.lib.callPackageWith (pkgs // { inherit (pkgs) lib; });
        directory = ./modules/packages;
      };

      devShells.x86_64-linux.default =
        let
          inherit (sops-nix.packages.x86_64-linux) sops-init-gpg-key sops-import-keys-hook ;
          inherit (nixpkgs.legacyPackages.x86_64-linux) nushell nvfetcher age sops ssh-to-age;
        in
        nixpkgs.legacyPackages.x86_64-linux.mkShell {
          packages = [
            nushell
            nvfetcher
            sops-init-gpg-key
            age
            sops
            ssh-to-age
          ];

          nativeBuildInputs = [ sops-import-keys-hook ];
        };
      
      # devShells.x86_64-linux.rust =
      #   nixpkgs.legacyPackages.x86_64-linux.mkShell {
      #     packages = with pkgs; [
      #       (rust-bin.stable.latest.default.override {
      #         extensions = ["rust-src"];
      #       })
      #       rustup 
      #       gcc
      #     ];
      #   };
    };
}
