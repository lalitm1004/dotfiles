{ config, pkgs, ... }: {
  # rust-analyzer needs the standard library sources to provide completion and
  # go-to-definition for `std`/`core`/`alloc`. NixOS's `rustc` doesn't ship the
  # `rust-src` component, so we point it at `rustPlatform.rustLibSrc` (the same
  # source nixpkgs' rust-analyzer wrapper uses).

  # For login shells (fish terminals, ssh, tty).
  home.sessionVariables = {
    RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";

    EDITOR = "hx";

    UV_NO_SYNC = "1";
    UV_PYTHON_DOWNLOADS = "never";
  };

  # For GUI apps in the systemd user session (e.g. VSCode launched from GDM).
  # This is the mechanism that reliably reaches Wayland apps.
  systemd.user.sessionVariables = {
    RUST_SRC_PATH = "${pkgs.rustPlatform.rustLibSrc}";
  };

  home.file = {
    ".config/user-dirs.dirs".text = ''
      XDG_DESKTOP_DIR="$HOME/.home/Desktop"
      XDG_DOWNLOAD_DIR="$HOME/.home/Downloads"
      XDG_TEMPLATES_DIR="$HOME/.home/Templates"
      XDG_PUBLICSHARE_DIR="$HOME/.home/Public"
      XDG_DOCUMENTS_DIR="$HOME/.home/Documents"
      XDG_MUSIC_DIR="$HOME/.home/Music"
      XDG_PICTURES_DIR="$HOME/.home/Pictures"
      XDG_VIDEOS_DIR="$HOME/.home/Videos"
      XDG_PROJECTS_DIR="$HOME/.home/Projects"
    '';
  };
}
