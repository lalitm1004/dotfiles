{ inputs, pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    vim
    curl
    wget
    git
    git-lfs

  ];

  programs.hyprland = {
    enable = true;
    package = inputs.hyprland.packages.${pkgs.system}.hyprland;
  };
}
