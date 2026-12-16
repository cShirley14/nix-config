# After Home Manager links editor settings as read-only, replace them with
# writable copies, so the editor can change settings at runtime.
# Nix still provides the initial content on each rebuild.
{ config, lib, ... }:
let
  configHome = config.xdg.configHome;
  makeWritable = path: ''
    if [ -L "${path}" ]; then
      cp --remove-destination "$(readlink "${path}")" "${path}"
      chmod u+w "${path}"
    fi
    # Remove the stale Home Manager backup left over from linkGeneration.
    # Because the writable copy above is identical to the store file HM just
    # linked, this backup is always redundant. Clearing it prevents the next
    # rebuild from failing with "Existing file ... would be clobbered by
    # backing up ..." when HM tries to back up the mutable file again.
    rm -f "${path}.backup"
  '';
in
{
  options.editorSettings.writableFiles = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
    description = "Editor settings files to turn into writable copies.";
  };

  config = {
    editorSettings.writableFiles = [
      "${configHome}/VSCodium/User/settings.json"
      "${configHome}/VSCodium/User/keybindings.json"
    ];

    home.activation.mutableEditorSettings =
      lib.hm.dag.entryAfter [ "linkGeneration" ]
        (lib.concatMapStrings makeWritable config.editorSettings.writableFiles);
  };
}
