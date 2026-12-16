{
  settings = {
    # Enable Extensiosn
    "org/gnome/shell" = {
      disable-user-extensions = false;
      disabled-extensions = "@as []";
    };

    # 12hr clock
    "org/gnome/desktop/interface" = {
      clock-format = "12h";
      gtk-theme = "adw-gtk3-dark";
      color-scheme = "prefer-dark";
    };

    # Power management - shutdown instead of suspend
    # "org/gnome/settings-daemon/plugins/power" = {
    #   sleep-inactive-ac-type = "shutdown";
    #   sleep-inactive-battery-type = "shutdown";
    # };

    # Power management
    "org/gnome/settings-daemon/plugins/power" = {
      sleep-inactive-ac-type = "suspend";
      sleep-inactive-battery-type = "suspend";
      sleep-inactive-battery-timeout = 1200;
    };

    # Screensaver: lock on activation, allow GNOME's normal idle activation.
    "org/gnome/desktop/screensaver" = {
      lock-enabled = true;
      idle-activation-enabled = true;
    };

    # GNOME's normal idle session blanking (5 min)
    "org/gnome/desktop/session" = {
      idle-delay = "uint32 300";
    };

    # Disable auto-login to require login after shutdown
    "org/gnome/login-screen" = {
      enable-automatic-login = false;
    };

    # "org/gnome/settings-daemon/plugin/media-keys/custom-keybindings/custom0" = {
    #   name = "emote";
    #   command = "emote";
    #   binding = "<Super>period";
    # };
  };
}
