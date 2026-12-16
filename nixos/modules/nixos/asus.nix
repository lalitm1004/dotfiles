{ ... }: {
  # ASUS ROG laptop controls: fan curves, platform profiles (Quiet/Balanced/
  # Performance), keyboard lighting, and battery charge limit.
  #
  # This enables the `asusd` daemon and installs the `asusctl` CLI plus the
  # `rog-control-center` GUI (they ship in the same package since asusctl 6.0).
  #
  # Requires the `asus-armoury` kernel module (mainline since Linux 6.19), which
  # is provided by `boot.kernelPackages = pkgs.linuxPackages_latest` in boot.nix.
  #
  # Usage (state is persisted by asusd to /etc/asusd/*.ron, so it survives
  # rebuilds — the fan curves are intentionally *not* declared here so the GUI /
  # asusctl can keep editing them):
  #
  #   asusctl profile list              # Quiet / Balanced / Performance
  #   asusctl profile get               # show active profile
  #   asusctl profile set Performance   # max cooling
  #
  #   # enable the built-in fan curves (0dB mode keeps fans off below ~57-64c):
  #   asusctl fan-curve --mod-profile Performance --enable-fan-curves true
  #   asusctl fan-curve --mod-profile Balanced   --enable-fan-curves true
  #
  #   # or a custom always-on curve (fan range 0-255, or use %):
  #   asusctl fan-curve --mod-profile Performance --fan cpu \
  #     --data "30c:20%,40c:25%,50c:35%,60c:50%,70c:70%,80c:90%,90c:100%,100c:100%"
  #
  #   rog-control-center                # GUI for all of the above
  services.asusd.enable = true;
}
