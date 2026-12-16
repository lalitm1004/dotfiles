{ pkgs, ... }: {
  # Docker daemon + CLI. Enabling this creates the `docker` group and starts the
  # `docker` systemd service. The user is added to the `docker` group in
  # users.nix so they can run `docker` without sudo.
  virtualisation.docker.enable = true;

  environment.systemPackages = with pkgs; [
    docker-compose
  ];
}
