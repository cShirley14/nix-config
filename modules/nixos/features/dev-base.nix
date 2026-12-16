# Everyday command-line and editor tools for development.
{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.my.dev-base.enable = lib.mkEnableOption "everyday development tools";

  config = lib.mkIf config.my.dev-base.enable {
    environment.systemPackages = with pkgs; [
      bashInteractive
      delta
      git-crypt
      git
      gnupg
      htop
      jq
      # nodePackages.prettier
      pandoc
      pre-commit
      shellcheck
      starship
      texliveSmall
      tree
      unzip
      vim
      vscodium
      wget
    ];
  };
}
