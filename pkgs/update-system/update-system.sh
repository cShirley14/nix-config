# Update the flake lock, build, show the changes, then switch if you agree.

usage() {
  cat <<'EOF'
Usage: update-system [--flake DIR] [--dev DIR] [--no-update] [--build-only]

  --flake DIR    host flake directory
  --dev DIR      use a local checkout for the nix-config input
  --no-update    keep the current flake.lock
  --build-only   build and show the changes, never switch
EOF
}

flake="@defaultFlake@"
dev=""
update=1
switch=1
while [ $# -gt 0 ]; do
  case "$1" in
    --flake) flake="${2:?--flake needs a directory}"; shift 2 ;;
    --dev) dev="${2:?--dev needs a directory}"; shift 2 ;;
    --no-update) update=0; shift ;;
    --build-only) switch=0; shift ;;
    -h | --help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
  esac
done

if [ -z "$flake" ] || [ ! -f "$flake/flake.nix" ] || [ ! -f "$flake/flake.lock" ]; then
  echo "No flake.nix and flake.lock in '$flake'. Use --flake DIR." >&2
  exit 1
fi
flake=$(realpath "$flake")

override=()
if [ -n "$dev" ]; then
  override=(--override-input nix-config "$(realpath "$dev")")
fi

lock_before=$(sha256sum "$flake/flake.lock")
if [ "$update" -eq 1 ]; then
  nix flake update --flake "$flake"
fi

host=$(cat /proc/sys/kernel/hostname)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
nix build "$flake#nixosConfigurations.\"$host\".config.system.build.toplevel" \
  "${override[@]}" --out-link "$tmp/system"
new=$(readlink -f "$tmp/system")

nvd diff /run/current-system "$new"

switched=0
if [ "$switch" -eq 1 ]; then
  read -r -p "Switch to this system? [y/N] " answer
  if [ "$answer" = y ] || [ "$answer" = Y ]; then
    sudo nixos-rebuild switch --store-path "$new"
    switched=1
  fi
fi
[ "$switched" -eq 1 ] || echo "Not switched: $new"

if [ "$(sha256sum "$flake/flake.lock")" != "$lock_before" ]; then
  echo
  echo "flake.lock changed. To keep it:"
  echo "  git -C '$flake' commit -m 'chore: update flake.lock' flake.lock && git -C '$flake' push"
  if [ "$switched" -eq 0 ]; then
    echo "To undo it:"
    echo "  git -C '$flake' restore flake.lock"
  fi
fi
