# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, pkgs-unstable, inputs,... }:

{
  nix = {
    settings = {
      auto-optimise-store = true;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      max-jobs = 2;
      cores = 3;
      extra-substituters = [
        "https://nix-community.cachix.org"
        "https://cache.nixos.org/"
        "https://hyprland.cachix.org"
        "https://chaotic-nyx.cachix.org/"
      ];
      extra-trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
        "chaotic-nyx.cachix.org-1:HfnXSw4pj95iI/n17rIDy40agHj12WfF+Gqk6SonIT8="
      ];
    };
    
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
  };
  # Use the systemd-boot EFI boot loader.
  boot = {
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
    kernelPackages = pkgs.linuxPackages_latest;
    supportedFilesystems = [ "exfat" ];
  };
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  time.timeZone = "Europe/Moscow";
  security = {
    pam = {
      services = {
        login.enableGnomeKeyring = true;
      };
    };
  };
  
  networking = {
    networkmanager.enable = true;
    nftables.enable = true;
    nameservers = [ "1.1.1.1" "8.8.8.8" "1.0.0.1" "8.8.4.4" ];
    firewall = {
      # allowedTCPPorts = [ 22 38847 25565 ];
      # allowedTCPPortRanges = [
      #   {
      #     from = 20000;
      #     to = 30000;
      #   }
      # ]; 
      trustedInterfaces = [ "utun0" "tailscale0" ];
    };
  };

  users.users.retinotopic = {
    isNormalUser = true;
    home = "/home/retinotopic";
    extraGroups = [ "wheel" "networkmanager" "libvirtd" "docker" ];
  };
  
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
    noto-fonts-color-emoji
  ];
    
  services = {
    tailscale.enable = false;
    fstrim.enable = true;
    gvfs.enable = true;
    tumbler.enable = true;
    gnome.gnome-keyring.enable = true;
    usbmuxd.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
    resolved = { 
      settings = {
        Resolve = {
          DNSSEC = "true";
          Domains = [ "~." ];
          FallbackDNS = [ "1.1.1.1#one.one.one.one" "1.0.0.1#one.one.one.one" ];
          DNSOverTLS = "true";
        };
      };
      enable = true;
    };
    openssh = {
      enable = true;
      authorizedKeysInHomedir = true;
      settings = {
        PermitRootLogin = "without-password";
        PasswordAuthentication = false;
        # X11Forwarding = true;
      };
      hostKeys = [
        {
          path = "/etc/ssh/ssh_host_ed25519_key";
          rounds = 100;
          type = "ed25519";         
        }
      ]; # ssh-keygen -t ed25519 -a 100 (on client)
      extraConfig = ''
        MaxStartups 5:50:10
        MaxSessions 1
      '';
    };
  };

  environment.sessionVariables = {
    WLR_NO_HARDWARE_CURSORS = "1";
    NIXOS_OZONE_WL = "1";
    QT_QPA_PLATFORM = "wayland;xcb";
    XCURSOR_THEME = "LyraF-cursors";
    XCURSOR_SIZE = "20";
    # QT_QML_GENERATE_QMLLS_INI = "ON";
  };

  environment.etc."xdg/menus/applications.menu".source =
    "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";

  hardware = {
    graphics = {
      enable = true;
    };
  };

  virtualisation = {
    podman = {
      enable = false;
      # dockerCompat = true;
    };
    docker = {
      enable = true;
      daemon.settings = {
        dns = [ "1.1.1.1" "8.8.8.8" ];
        registry-mirrors = [ "https://mirror.gcr.io" ];
      };
      rootless = {
        enable = false;
        setSocketVariable = false;
      };
    };
    libvirtd.enable = true;
  };

  #
  system.stateVersion = "24.11";
  #
}

