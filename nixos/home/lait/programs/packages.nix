{ inputs, pkgs, ... }: {
  nixpkgs.config.allowUnfree = true;

  home.packages = with pkgs; [
    # Games
    prismlauncher

    # Browsers
    brave
    firefox

    # Communication
    discord

    # Editors
    opencode

    # Terminal
    fish
    kitty
    tmux

    # Files
    kdePackages.dolphin

    # Fonts
    nerd-fonts.jetbrains-mono

    # Hyprland / Wayland
    brightnessctl
    cliphist
    hyprcursor
    hyprpolkitagent
    pamixer
    wl-clipboard

    # Hyprland extras (flake inputs)
    inputs.rose-pine-hyprcursor.packages.${pkgs.system}.default

    # Utilities
    viddy
    cloudflare-warp
    amneziawg-tools
    gh
    iproute2
    ripgrep
    stow
    just
    zip
    unzip
    btop

    # Toolchains

    # Node
    nodejs_24 # LTS, includes npm

    # Python
    uv

    # C / C++
    clang-tools
    cmake
    gcc
    gdb
    gnumake
    pkg-config

    # Rust
    cargo
    clippy
    rust-analyzer
    rustc
    rustfmt
    rustPlatform.rustLibSrc

    # Go
    go
    gopls

    # Nix
    nixfmt

    # Language servers
    lua-language-server
    nil
    pyright
    qt6.qtdeclarative
    ruff
    svelte-language-server
    taplo
    typescript-language-server
    vscode-langservers-extracted
    yaml-language-server
    yamlfmt
  ];
}
