{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }: 
    let
      system = "x86_64-linux";
      vmHostname = "vmLab";
      vmConfiguration = "nixosConfigurations.${system}.${vmHostname}";
      vmPackageConfiguration = "packages.${system}.${vmHostname}";
    in {

    ${vmConfiguration} = nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [ ./configuration.nix ];
    }; 

    ${vmPackageConfiguration} = self.${vmConfiguration}.config.system.build.vm;

    packages.${system}.default = self.${vmPackageConfiguration};

  };
}
