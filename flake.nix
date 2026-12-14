{
  description = "umbreon-sddm lockscreen";

  outputs = { self }: {
    nixosModules.default = import ./module.nix;
    nixosModules.umbreon-qylock = self.nixosModules.default;
  };
}
