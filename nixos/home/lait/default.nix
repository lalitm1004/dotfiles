{ inputs, ... }: {
  home.username = "lait";
  home.homeDirectory = "/home/lait";

  imports = [
    inputs.caelestia-shell.homeManagerModules.default
    ./env.nix
    ./programs/bat.nix
    ./programs/caelestia.nix
    ./programs/eza.nix
    ./programs/fish.nix
    ./programs/git.nix
    ./programs/helix.nix
    ./programs/hyprland.nix
    ./programs/kitty.nix
    ./programs/packages.nix
    ./programs/vscode.nix
    ./programs/zoxide.nix
  ];

  home.stateVersion = "26.05";
}
