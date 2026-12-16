{
  description = "Local Nixos Setup";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    catppuccin.url = "github:catppuccin/nix";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    nix-vscode-extensions.url = "github:nix-community/nix-vscode-extensions";
  };

  outputs =
    {
      nixpkgs,
      nix-vscode-extensions,
      catppuccin,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      # Where all the helper pkgs live.
    in
    {
      # Generic modules only. Needs `username` in specialArgs.
      nixosModules = {
        default = ./nixos/default.nix;
        home =
          { username, ... }:
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.users.${username} = {
              imports = [
                ./modules/home/default.nix
                catppuccin.homeModules.catppuccin
              ];
            };
            home-manager.extraSpecialArgs = {
              vscodeExtensions = nix-vscode-extensions.extensions.${system};
              inherit username;
            };
          };
      };
      formatter.${system} = pkgs.nixfmt;

      packages.${system}.update-system = pkgs.callPackage ./pkgs/update-system { };
    };
}
