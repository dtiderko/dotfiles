{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    nixvim.url = "github:nix-community/nixvim";
  };

  outputs =
    { nixvim, ... }@inputs:
    let
      configuration = nixvim.lib.evalNixvim {
        system = "x86_64-linux";
        modules = [ ./config ];
      };
    in
    {
      checks."x86_64-linux".default = configuration.config.build.test;
      packages."x86_64-linux".default = configuration.config.build.package;
    };
}
