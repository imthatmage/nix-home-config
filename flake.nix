{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = inputs@{ self, nixpkgs, ... }: {
    nixosConfigurations.nix-home = nixpkgs.lib.nixosSystem {
      modules = [ ./hosts/nix-home/default.nix ];
    };
  };
}
