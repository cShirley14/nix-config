# update-system: update the flake lock, build, show changes, switch on request.
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.update-system;
in
{
  options.my.update-system = {
    enable = lib.mkEnableOption "the update-system command";
    flake = lib.mkOption {
      type = lib.types.str;
      default = "";
      example = "$HOME/src/host-flake";
      description = "Default host flake directory. Expanded by the shell when the command runs.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      (pkgs.callPackage ../../../pkgs/update-system { defaultFlake = cfg.flake; })
    ];
  };
}
