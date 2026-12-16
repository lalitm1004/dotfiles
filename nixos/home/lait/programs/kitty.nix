{ ... }: {
  programs.kitty = {
    enable = true;
    settings = {
      background_opacity = "0.4";
      term = "xterm-256color";
    };
  };
}
