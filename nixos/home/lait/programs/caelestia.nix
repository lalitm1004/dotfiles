{ inputs, pkgs, ... }:
let
  # Patch the dashboard profile picture from a pill shape to a plain circle.
  caelestiaShell = inputs.caelestia-shell.packages.${pkgs.system}.with-cli.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      substituteInPlace modules/dashboard/dash/User.qml \
        --replace 'shape: MaterialShape.Pill' 'shape: MaterialShape.Circle'
      substituteInPlace modules/lock/center/ProfilePic.qml \
        --replace 'shape: MaterialShape.ClamShell' 'shape: MaterialShape.Circle'
      substituteInPlace services/Brightness.qml \
        --replace '"brightnessctl", "s"' '"brightnessctl", "-d", "amdgpu_bl1", "s"'
      substituteInPlace services/Brightness.qml \
        --replace '$(brightnessctl g) $(brightnessctl m)' '$(brightnessctl -d amdgpu_bl1 g) $(brightnessctl -d amdgpu_bl1 m)'
    '';
  });

  # Custom blue/dark scheme: surfaces #231f20, cobalt accent #5f88f3, text paper white.
  schemeColours = {
    primary_paletteKeyColor = "5f88f3";
    secondary_paletteKeyColor = "8a8183";
    tertiary_paletteKeyColor = "8a8183";
    neutral_paletteKeyColor = "8a8183";
    neutral_variant_paletteKeyColor = "877b7e";

    background = "231f20";
    onBackground = "f2f1ed";
    surface = "231f20";
    surfaceDim = "181516";
    surfaceBright = "3a3435";
    surfaceContainerLowest = "131112";
    surfaceContainerLow = "231f20";
    surfaceContainer = "282324";
    surfaceContainerHigh = "322c2d";
    surfaceContainerHighest = "3c3536";
    onSurface = "f2f1ed";
    surfaceVariant = "4a4445";
    onSurfaceVariant = "c7c3bd";
    inverseSurface = "f2f1ed";
    inverseOnSurface = "2e292a";
    outline = "948c8e";
    outlineVariant = "4a4445";
    shadow = "000000";
    scrim = "000000";
    surfaceTint = "5f88f3";

    primary = "5f88f3";
    onPrimary = "ffffff";
    primaryContainer = "93b2f9";
    onPrimaryContainer = "0d1f43";
    inversePrimary = "bfd2fc";

    secondary = "f2f1ed";
    onSecondary = "231f20";
    secondaryContainer = "3a3435";
    onSecondaryContainer = "f2f1ed";

    tertiary = "f2f1ed";
    onTertiary = "231f20";
    tertiaryContainer = "3a3435";
    onTertiaryContainer = "f2f1ed";

    error = "d15454";
    onError = "ffffff";
    errorContainer = "5c2b2b";
    onErrorContainer = "f2f1ed";

    success = "4a9e6a";
    onSuccess = "ffffff";
    successContainer = "2e5c3e";
    onSuccessContainer = "f2f1ed";

    primaryFixed = "93b2f9";
    primaryFixedDim = "bfd2fc";
    onPrimaryFixed = "0d1f43";
    onPrimaryFixedVariant = "143369";
    secondaryFixed = "f2f1ed";
    secondaryFixedDim = "c7c3bd";
    onSecondaryFixed = "231f20";
    onSecondaryFixedVariant = "3a3435";
    tertiaryFixed = "f2f1ed";
    tertiaryFixedDim = "c7c3bd";
    onTertiaryFixed = "231f20";
    onTertiaryFixedVariant = "3a3435";

    term0 = "231f20";
    term1 = "d15454";
    term2 = "4a9e6a";
    term3 = "c4a14a";
    term4 = "5f88f3";
    term5 = "6a5ba0";
    term6 = "4a8aa8";
    term7 = "f2f1ed";
    term8 = "6a6264";
    term9 = "e07070";
    term10 = "6ab88a";
    term11 = "d6b86a";
    term12 = "5f88f3";
    term13 = "8a7ac0";
    term14 = "6aa8c4";
    term15 = "ffffff";
  };
in
{
  programs.caelestia = {
    enable = true;
    package = caelestiaShell;
    cli.enable = true;

    settings = {
      general.apps.terminal = [ "kitty" ];
      paths.wallpaperDir = "~/.config/wallpapers";
      paths.sessionGif = "";
      paths.mediaGif = "";
      border = {
        thickness = 2;
        rounding = 4;
        smoothing = 20;
        screenRounding = 0;
      };
      bar.workspaces = {
        displayType = "text";
        label = "󰫣";
        occupiedLabel = "󰫣";
        activeLabel = "󰫢";
        showWindows = false;
      };
      bar.entries = [
        { id = "logo"; enabled = true; }
        { id = "workspaces"; enabled = true; }
        { id = "spacer"; enabled = true; }
        { id = "activeWindow"; enabled = false; }
        { id = "spacer"; enabled = true; }
        { id = "tray"; enabled = true; }
        { id = "clock"; enabled = true; }
        { id = "statusIcons"; enabled = true; }
        { id = "power"; enabled = true; }
      ];
      bar.clock.showIcon = false;
      appearance.font.body.small.size = 10;
    };
  };

  home.file.".face".source = ../assets/me.png;

  xdg.configFile."caelestia/shell-tokens.json".text = builtins.toJSON {
    appearance.spacing.medium = 20;
  };

  xdg.stateFile."caelestia/scheme.json".text = builtins.toJSON {
    name = "custom";
    flavour = "default";
    mode = "dark";
    variant = "tonalspot";
    colours = schemeColours;
  };
}
