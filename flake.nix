{
  description = "Therocking laptop configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nur.url = "github:nix-community/NUR";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs:
  let
    system = "x86_64-linux";
    username = "therocking";   # <-- change if needed
    hostname = "nixos-laptop"; # <-- change if needed
    pkgs = import nixpkgs { 
       inherit system; 
       config.allowUnfree = true;
    };
  in {
    nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [
        ./host/default.nix

        home-manager.nixosModules.home-manager
        {
          home-manager.useUserPackages = true;
        }
      ];
      specialArgs = {
        inherit self inputs username hostname;
      };
    };
  };
}
