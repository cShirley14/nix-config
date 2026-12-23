# update-system: update the flake lock, build, show changes, switch if you agree.
# Set FLAKE to the host flake directory (environment.variables.FLAKE), or pass it as the first argument.
{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.my.update-system.enable = lib.mkEnableOption "the update-system command";

  config = lib.mkIf config.my.update-system.enable {
    environment.systemPackages = [
      pkgs.nvd
      (pkgs.writeShellScriptBin "update-system" ''
        set -e
        flake=$FLAKE
        [ -n "$1" ] && flake=$1

        old=$(readlink -f /run/current-system)
        nix flake update --flake "$flake"
        new=$(nix build --no-link --print-out-paths "$flake#nixosConfigurations.$(uname -n).config.system.build.toplevel")

        nvd diff "$old" "$new"
        read -r -p "Switch? [y/N] " answer
        if [ "$answer" != y ]; then
          echo "Not switched. To drop the lock change: git -C $flake restore flake.lock"
          exit 0
        fi

        sudo nixos-rebuild switch --store-path "$new"
        git -C "$flake" diff --quiet flake.lock || git -C "$flake" commit -m "chore: lockfile update" flake.lock
      '')
    ];
  };
}
