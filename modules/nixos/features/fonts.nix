# Coding and emoji fonts.
{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.my.fonts.enable = lib.mkEnableOption "coding and emoji fonts";

  config = lib.mkIf config.my.fonts.enable {
    fonts.packages = with pkgs; [
      cascadia-code
      noto-fonts
      noto-fonts-color-emoji
      fira-code
      fira-code-symbols
    ];
  };
}
