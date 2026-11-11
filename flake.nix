{
  inputs = {
    agenix.url = "github:ryantm/agenix";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    copyparty.url = "github:9001/copyparty";
  };
  outputs = inputs@{ self, nixpkgs, agenix, copyparty, ... }: {
      nixosConfigurations.battlegodsworshippers = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
        ./hardware-configuration.nix
        ./modules/acme.nix
        ./modules/agenix.nix
        ./modules/copyparty.nix
        ./modules/nginx.nix

        copyparty.nixosModules.default { nixpkgs.overlays = [ copyparty.overlays.default ]; }
        agenix.nixosModules.default
      ];
    };
  };
}
