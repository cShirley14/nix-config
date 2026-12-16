# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ ... }:
{
  imports = [
    ../modules/nixos/core
    ../modules/nixos/features
  ];

  catppuccin.autoEnable = false;

  environment.pathsToLink = [ "/share/zsh" ];

  programs.zsh.enable = true;

  ####################
  # One Off Settings #
  ####################
  # Enable sound with pipewire.
  # sound.enable = true;

  security.rtkit.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
}
