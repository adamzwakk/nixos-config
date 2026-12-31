{
    inputs = {
        stable.url = "github:nixos/nixpkgs/release-26.11";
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
        nvf = {
          url = "github:NotAShelf/nvf";
          inputs.nixpkgs.follows = "nixpkgs";
        };

        # Secure Boot
        lanzaboote = {
          url = "github:nix-community/lanzaboote/v1.1.0";
          inputs.nixpkgs.follows = "nixpkgs";
        };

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

    outputs = { self, nixpkgs, stable, sops-nix, nixos-hardware, disko, comfyui-nix, ... }@inputs: let
      system = "x86_64-linux";
      pkgs = import nixpkgs { 
        inherit system;
        config.allowUnfree = true;
      };
    in {
      nixosConfigurations = {
        TKF13 = nixpkgs.lib.nixosSystem { ## Framework Laptop
          inherit system;
          modules = [
            ./modules/system
            ./modules/system/hosts/TKF13
          ];

          specialArgs.flake-inputs = inputs;
        };

        ZwakkTower = nixpkgs.lib.nixosSystem { ## Main Tower
          inherit system;
          modules = [
            ./modules/system
            ./modules/system/hosts/ZwakkTower
          ];

          specialArgs.flake-inputs = inputs;
        };

        Enzo = nixpkgs.lib.nixosSystem { ## AI Box
          inherit system;
          modules = [
            ./modules/system
            ./modules/system/hosts/Enzo
          ];

          specialArgs.flake-inputs = inputs;
        };

        Roo = stable.lib.nixosSystem { ## Tara Laptop
          inherit system;
          modules = [
            ./modules/system
            ./modules/system/hosts/Roo
          ];

          specialArgs.flake-inputs = inputs;
        };
      };

      packages.${system} = pkgs.lib.packagesFromDirectoryRecursive {
        callPackage = pkgs.lib.callPackageWith (pkgs // { inherit (pkgs) lib; });
        directory = ./modules/packages;
      };

      devShells.${system}.default =
        pkgs.mkShell {
          # Packages that you can run from the shell
          packages = with pkgs; [
            nh             # Nix Helper
            age            # age encryption tools
            sops           # SOPS
            ssh-to-age     # ssh‑to‑age helper
          ];

          # Tools that are only needed at build time
          nativeBuildInputs = with inputs.sops-nix.packages.${system}; [
            sops-init-gpg-key
            sops-import-keys-hook
          ];
        };
    };
}
