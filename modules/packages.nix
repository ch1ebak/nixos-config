{
  config,
  lib,
  pkgs,
  ...
}:

{

  programs = {
    dconf = {
      enable = true;
      profiles.user.databases = [
        {
          settings."org/gnome/desktop/interface" = {
            gtk-theme = "Nordic-darker";
            icon-theme = "Adwaita";
            cursor-theme-name = "capitaine-cursors-white 15";
            font-name = "Atkinson Hyperlegible 10";
            document-font-name = "Atkinson Hyperlegible 10";
            monospace-font-name = "JetBrainsMono Nerd Font 10";
          };
        }
      ];
    };
  };

  services = {
    displayManager = {
      ly.enable = true;
      autoLogin = {
        enable = true;
        user = "karna";
      };
    };
    fstrim.enable = true;
    gnome.gnome-keyring.enable = true;
    gvfs.enable = true;
    libinput.enable = true;
    power-profiles-daemon.enable = true;
    udisks2.enable = true;
    upower.enable = true;
    xserver.videoDrivers = [ "nvidia" ];
    pipewire = {
      enable = true;
      pulse.enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      wireplumber.enable = true;
    };
    syncthing = {
      enable = true;
      openDefaultPorts = true;
      user = "karna";
      configDir = "/home/karna/.config/syncthing";
    };
  };

  fonts = {
    packages = with pkgs; [
      atkinson-hyperlegible
      cantarell-fonts
      nerd-fonts.jetbrains-mono
      noto-fonts
    ];
  };

  security.polkit.enable = true;

  systemd = {
    user.services.polkit-gnome-authentication-agent-1 = {
      description = "polkit-gnome-authentication-agent-1";
      wantedBy = [ "graphical-session.target" ];
      wants = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
        Restart = "on-failure";
        RestartSec = 1;
        TimeoutStopSec = 10;
      };
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-wlr
    ];
    config = {
      common.default = "gtk";
    };
    xdgOpenUsePortal = false;
  };

  environment = {
    systemPackages = with pkgs; [
      adwaita-icon-theme
      any-nix-shell
      bat
      brave-origin
      brightnessctl
      btop
      calibre
      capitaine-cursors
      ddcutil
      dopamine
      duf
      easyeffects
      eilmeldung
      fastfetch
      fd
      feh
      ferdium
      file-roller
      fzf
      gh
      ghostty
      git
      github-desktop
      imagemagick
      killall
      librewolf
      lsd
      lsp-plugins
      mpv
      ncdu
      neovim
      nwg-look
      polkit
      polkit_gnome
      qbittorrent
      ripgrep
      stow
      syncthing
      trash-cli
      tree
      wget
      wineWow64Packages.stable
      xdg-utils
      yazi
      zoxide
    ];
  };

}
