{ ... }: {
  imports = [
    ./nix.nix
    ./boot.nix
    ./asus.nix
    ./nvidia.nix
    ./networking.nix
    ./locale.nix
    ./desktop.nix
    ./sound.nix
    ./printing.nix
    ./security.nix
    ./users.nix
    ./docker.nix
    ./packages.nix
  ];
}
