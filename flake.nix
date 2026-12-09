{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  inputs.flake-utils.url = "github:numtide/flake-utils";
  inputs.flake-compat = {
    url = "github:edolstra/flake-compat";
    flake = false;
  };
  inputs.arion = {
    url = "github:hercules-ci/arion";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      arion,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in
      rec {
        nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            ./vm.nix
            {
              imports = [
                arion.nixosModules.arion
              ];

              virtualisation.arion = {
                backend = "podman-socket";
                projects.example = {
                  serviceName = "example";
                  settings = {
                    imports = [ ./arion-compose.nix ];
                  };
                };
              };
            }
          ];
        };

        packages.default = nixosConfigurations.vm.config.system.build.vm;
      }
    )
    // {
      pkgs = import nixpkgs {
        config = { };
        overlays = [ ];
        system = "x86_64-linux";
      };
    };
}
