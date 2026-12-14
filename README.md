# umbreon themm for qylock
So this is just my umbreon theme for the [Munchlax theme from qylock](https://github.com/Darkkal44/qylock)

# How to use
1. Add the input to `flake.nix`
```nix
inputs = {
  # use unstable
  nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  qylock.url = "github:Goooosi/umbreon-qylock";
  inputs.nixpkgs.follows = "nixpkgs";
}
```
2. Add to system modules in your outputs
```nix
outputs = { nixpkgs, lockscreen, ... }: {
  nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
      modules = [
        lockscreen.nixosModules.default
      ];
    };
};
```
