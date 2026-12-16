# Cloud command-line and infrastructure-as-code tools.
{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.my.cloud.enable = lib.mkEnableOption "cloud and infrastructure tools";

  config = lib.mkIf config.my.cloud.enable {
    environment.systemPackages = with pkgs; [
      awscli2
      # tenv
      # terraform-docs
      terraform-ls
      terraform
    ];
  };
}
