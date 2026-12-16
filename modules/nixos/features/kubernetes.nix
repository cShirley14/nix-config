# Container and Kubernetes tooling.
{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.my.kubernetes.enable = lib.mkEnableOption "container and Kubernetes tools";

  config = lib.mkIf config.my.kubernetes.enable {
    environment.systemPackages = with pkgs; [
      docker
      k3s
      kubectl
      runc
      cilium-cli
    ];

    virtualisation.docker.enable = true;
  };
}
