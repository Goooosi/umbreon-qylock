{
  description = "umbreon-sddm lockscreen";

  outputs = { self }: {
    nixosModules.default = import ./module.nix;
    nixosModules.lockscreen = self.nixosModules.default;
  };
}
