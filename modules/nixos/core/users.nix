{ pkgs, username, ... }: {
  defaultUserShell = pkgs.zsh;
  users.${username}= {
    isNormalUser = true;
    description = username;
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      firefox
    ];
  };
}
