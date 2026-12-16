{
  lib,
  writeShellApplication,
  coreutils,
  nvd,
  defaultFlake ? "",
}:
writeShellApplication {
  name = "update-system";
  runtimeInputs = [
    coreutils
    nvd
  ];
  # nix and sudo come from the system PATH.
  text = lib.replaceStrings [ "@defaultFlake@" ] [ defaultFlake ] (
    builtins.readFile ./update-system.sh
  );
}
