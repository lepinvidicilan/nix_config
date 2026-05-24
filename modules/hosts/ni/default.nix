{self, inputs, ...}: {
  flake.nixosConfigurations.ni = inputs.nixpkgs.lib.nixosSystem {
    modules=[
      self.nixosModules.niConfiguration
    ];
  };
}
