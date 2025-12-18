{
  description = "A recreation of the docker compose stack - in pure nixos - built and run within a VM";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }: 
    let
      system = "x86_64-linux";
      vmHostname = "vmLab";
      vmConfiguration = "nixosConfigurations.${system}.${vmHostname}";
      vmPackageConfiguration = "packages.${system}.${vmHostname}";
      pkgs = import nixpkgs { inherit system; overlays = []; };
    in {

    # nixos host configuration
    ${vmConfiguration} = nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [ ./configuration.nix ];
    }; 

    # vm package configuration
    ${vmPackageConfiguration} = self.${vmConfiguration}.config.system.build.vm;

    packages.${system} = {
      # set vm as default package
      default = self.${vmPackageConfiguration};

      # other packages
      # container image build output
      dockerImage = import ./dockertools.nix { inherit pkgs; };
    };
  };
}
