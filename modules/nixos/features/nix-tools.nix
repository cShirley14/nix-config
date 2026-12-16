# Tools for writing and checking Nix code and comparing system builds.
{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.my.nix-tools.enable = lib.mkEnableOption "Nix development tools";

  config = lib.mkIf config.my.nix-tools.enable {
    environment.systemPackages = with pkgs; [
      nil
      nixfmt
      nixpkgs-fmt
      nvd
    ];
  };
}
