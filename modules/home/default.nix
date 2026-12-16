{
  config,
  osConfig,
  pkgs,
  lib,
  vscodeExtensions,
  username,
  ...
}:
{
  imports = [
    ./features/mutable-vscode-settings.nix
  ];
  # 🏡 Home Manager essential settings.
  home = import ./settings.nix { inherit pkgs config username; };

  # 👣 Gnome. Needs the system dconf service (Home Manager dconf option docs).
  dconf = import ./features/dconf.nix // {
    enable = osConfig.programs.dconf.enable;
  };

  # Local programs.
  programs = {
    # 🏡 Let Home Manager install and manage itself.
    home-manager.enable = true;

    # Vim
    vim = import ./features/vim/vim.nix { inherit pkgs; };

    # Starship
    starship = import ./features/starship.nix;

    # Terminator
    terminator = import ./features/terminator.nix { inherit pkgs; };

    # VSCodium
    vscodium = import ./features/vscode.nix { inherit pkgs vscodeExtensions; };
    # vscode = import ./features/vscode-official.nix { inherit pkgs vscodeExtensions; };

    # direnv
    direnv = {
      enable = true;
    };

    # fzf
    fzf = {
      enable = true;
      defaultCommand = "fd --type f --hidden --follow --exclude .git";
      defaultOptions = [
        "--height=80%"
        "--layout=reverse"
      ];
    };

    # git
    git = import ./features/git.nix { inherit pkgs; };

    # ssh
    ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "*" = {
          ServerAliveInterval = 60;
          ServerAliveCountMax = 3;
          HashKnownHosts = "yes";
        };
      };
    };

    # zsh
    zsh = import ./features/zsh.nix { inherit lib; };
  };

  catppuccin = {
    starship.enable = true;
    # `autoEnable` now controls port auto-enrollment; `enable` is the global
    # toggle. Set autoEnable = true to preserve the previous behavior where
    # `enable = true` auto-enrolled all ports, and silence the deprecation
    # warning.
    autoEnable = true;
    enable = true;
    gtk.icon.enable = true;
    flavor = "macchiato";
    # Use vscode-icons instead of catppuccin icons
    vscodium.profiles.default.icons.enable = false;
    # optionally configure the extension settings, defaults are shown below:
    # vscode.profiles.default = {
    #   accent = "mauve";
    #   settings = {
    #     boldKeywords = true;
    #     italicComments = true;
    #     italicKeywords = true;
    #     colorOverrides = { };
    #     customUIColors = { };
    #     workbenchMode = "default";
    #     bracketMode = "rainbow";
    #     extraBordersEnabled = false;
    #   };
    # };
  };

  services = {
    gpg-agent = {
      enable = true;
      pinentry = {
        package = pkgs.pinentry-gnome3;
      };
    };
  };
}
