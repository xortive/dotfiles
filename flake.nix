{
  description = "Portable Home Manager and nix-darwin configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-24.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-24.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, home-manager, nix-darwin, ... }:
    let
      homeModule = import ./modules;
      darwinModule = import ./modules/nix-darwin;
    in
    {
      homeManagerModules = {
        default = homeModule;
        personal = homeModule;
      };

      darwinModules = {
        default = darwinModule;
        personal = darwinModule;
      };

      # A caller supplies its user and machine modules. This deliberately has no
      # host output, hostname, username, home path, or employer-specific data.
      lib.mkDarwinConfiguration = {
        system,
        username,
        homeDirectory,
        extraModules ? [ ],
        extraHomeModules ? [ ],
      }:
        nix-darwin.lib.darwinSystem {
          inherit system;
          modules = [
            darwinModule
            home-manager.darwinModules.home-manager
            {
              # nix-darwin requires this compatibility value. It is not a
              # machine identity and should be changed only by a caller that
              # understands the compatibility implications.
              system.stateVersion = 5;

              # nix-darwin derives Home Manager's home directory from the
              # Darwin user record, so establish that record from caller input.
              users.users.${username}.home = homeDirectory;

              home-manager.extraSpecialArgs = { inherit inputs; };
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.${username} = {
                imports = [ homeModule ] ++ extraHomeModules;
                home = {
                  inherit username homeDirectory;
                  stateVersion = "24.11";
                };
              };
            }
          ] ++ extraModules;
        };
    };
}
