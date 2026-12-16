# Settings every machine gets: Nix, locale, the main user, known hosts.
{
  pkgs,
  username,
  ...
}:
{
  imports = [ ./known-hosts.nix ];

  nix = import ./nix.nix { inherit pkgs; };

  i18n = import ./i18n.nix;

  users = import ./users.nix { inherit pkgs username; };
}
