# GNOME desktop apps, extensions, theme and terminal.
{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.my.desktop.enable = lib.mkEnableOption "desktop apps and extensions";

  config = lib.mkIf config.my.desktop.enable {
    environment.systemPackages = with pkgs; [
      adw-gtk3
      nautilus
      gnome-calculator
      gnome-characters
      gnomeExtensions.appindicator
      gnomeExtensions.dash-to-panel
      pinentry-gnome3
      terminator
      xclip
    ];
  };
}
