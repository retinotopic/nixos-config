# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, pkgs-unstable, inputs,... }:

{
  imports = [
    inputs.happ-nix.nixosModules.default
    ../home/home.nix
  ];

  programs = {
    happ = {
      enable = true;
      tunMode.enable = true;
    };
    gamescope.enable = true;
    throne = {
      enable = true;
      tunMode.enable = true;
    };
    niri.enable = true;
    mosh.enable = true;
    virt-manager.enable = true;
    nix-ld = {
      enable = true;
    };
    steam = {
      package = pkgs-unstable.steam;
      enable = true;
    };
    appimage = {
      enable = true;
      binfmt = true;
    };
    vim.enable = true;
    git.enable = true;
    htop.enable = true;
    dconf.enable = true;
    chromium.enable = true;
    xwayland.enable = true;
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
    obs-studio = {
      enable = true;
      plugins = with pkgs.obs-studio-plugins; [
        wlrobs
        obs-backgroundremoval
        obs-pipewire-audio-capture
        obs-vaapi
        obs-gstreamer
        obs-vkcapture
      ];
    };
  }; 

  environment.systemPackages = [
    pkgs.wget
    pkgs.bc
    pkgs.lm_sensors
    pkgs.tree
    pkgs.kitty
    pkgs.delta
    pkgs.byedpi
    pkgs.pwvucontrol
    pkgs.ffmpeg
    pkgs.scc
    pkgs.streamlink
    pkgs.docker-compose
    pkgs.unrar
    pkgs.unzip
    pkgs.p7zip
    pkgs.distrobox
    pkgs.boxbuddy
    pkgs.steam-run
    pkgs.qbittorrent
    pkgs.dysk
    pkgs.xwayland-satellite
    pkgs.git-filter-repo
    pkgs.winetricks
    pkgs.wineWow64Packages.waylandFull
    pkgs.cosmic-applets
    pkgs.gearlever
    pkgs-unstable.stremio-service
    pkgs.helix
    pkgs-unstable.telegram-desktop
    pkgs-unstable.prismlauncher
    pkgs.discord
    pkgs.usbimager
    pkgs.xkb-switch
    pkgs.xkblayout-state
    pkgs.libnotify
    pkgs.socat
    pkgs-unstable.kdePackages.qtdeclarative
    pkgs-unstable.haruna
    pkgs.protonup-qt
    pkgs.shotcut
    pkgs.umu-launcher
    pkgs.quickshell
    pkgs-unstable.stremio-linux-shell
    pkgs.lyra-cursors
    pkgs.cava
    pkgs-unstable.kdePackages.dolphin
    pkgs-unstable.kdePackages.dolphin-plugins
    pkgs-unstable.kdePackages.ark
    pkgs-unstable.kdePackages.kio
    pkgs-unstable.kdePackages.kio-extras
    pkgs-unstable.kdePackages.kio-fuse
    pkgs-unstable.kdePackages.ffmpegthumbs
    pkgs-unstable.pi-coding-agent
    pkgs-unstable.woeusb-ng
    config.pkgs-wrapped.foot
    config.pkgs-wrapped.yazi
    config.pkgs-wrapped.nushell
    config.pkgs-wrapped.fuzzel
    config.pkgs-wrapped.btop
    config.pkgs-wrapped.fastfetch
    inputs.helix-fork.packages.${pkgs.system}.default
    inputs.helium-flake.packages.${pkgs.system}.default
  ];

  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-wlr
      pkgs.xdg-desktop-portal
      pkgs.xdg-desktop-portal-termfilechooser
      pkgs.kdePackages.xdg-desktop-portal-kde
      pkgs.xdg-desktop-portal-xapp
    ];
    configPackages = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal
    ];
  };

}


