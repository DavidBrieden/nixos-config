{
  description = "pc-specific NixOS configuration";

  # Host-spezifische Inputs (optional, falls nötig)
  inputs = {
    common.url = "path:../..";
    nixpkgs.follows = "common/nixpkgs";
    quickshell = {
      url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";
    };
    hermes-agent.url = "github:NousResearch/hermes-agent";
  };

  outputs = { self, nixpkgs, common, hermes-agent,  ... }@inputs: {
    nixosConfigurations.nixos-pc = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {
        inherit inputs;
        inherit (common) nixosModules;
      };
      modules = [
        ./hardware-configuration.nix
        hermes-agent.nixosModules.default
        common.nixosModules.common
        ./configuration.nix
      ];
    };
  };
}
