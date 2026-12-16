{ config, pkgs, ... }: {
  # NVIDIA RTX 5060 (Blackwell) — hybrid graphics via PRIME render offload.
  #
  # NOTE: `hardware.nvidia.enabled` is read-only and only becomes `true` when
  # "nvidia" is listed here. Without this the whole module (kernel modules,
  # nvidia-smi, modesetting, PRIME) stays inert even with `prime.offload` set.
  services.xserver.videoDrivers = [ "nvidia" ];
  #
  # The AMD Radeon iGPU drives the display (so Hyprland/Wayland stays on the
  # integrated GPU); the RTX 5060 is used on demand by prefixing commands with
  # `nvidia-offload` (e.g. `nvidia-offload steam`).
  #
  # Bus IDs (from `lspci -D`):
  #   0000:64:00.0  NVIDIA GB206M [GeForce RTX 5060]  ->  PCI:64:0:0
  #   0000:65:00.0  AMD Strix [Radeon 880M/890M]      ->  PCI:65:0:0
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.nvidia = {
    # Required for Wayland/Hyprland.
    modesetting.enable = true;

    # Blackwell (RTX 50 series) requires the open kernel modules.
    open = true;

    nvidiaSettings = true;

    # Let the dGPU power down when idle (less heat, better battery).
    powerManagement.enable = true;

    # The `stable` (production) driver, currently 595.x, supports the RTX 5060.
    package = config.boot.kernelPackages.nvidiaPackages.stable;

    prime = {
      offload.enable = true;
      offload.enableOffloadCmd = true;

      # Integrated AMD GPU (drives the display)
      amdgpuBusId = "PCI:65:0:0";
      # Discrete NVIDIA GPU
      nvidiaBusId = "PCI:64:0:0";
    };
  };

  # CUDA toolkit (nvcc compiler + runtime libraries).
  #
  # `nvidia-smi` reports "CUDA Version: 13.2", i.e. that's the newest toolkit
  # the driver can run, so pin to CUDA 13.2 rather than the nixpkgs default
  # (13.4) to avoid runtime "driver version is insufficient" failures.
  environment.systemPackages = [
    pkgs.cudaPackages_13_2.cudatoolkit
  ];
}
