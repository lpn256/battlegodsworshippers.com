{ config, lib, pkgs, ... }: {
  imports = [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./modules/acme.nix
      ./modules/agenix.nix
      ./modules/copyparty.nix
      ./modules/nginx.nix
  ];

  boot.loader = {
    grub.enable = false;
    generic-extlinux-compatible.enable = true;
  };

  networking = {
    hostName = "battlegodsworshippers";
    networkmanager.enable = true;

    firewall = {
      allowedTCPPorts = [ 22 80 443 ];
      allowedUDPPorts = [ 80 443 ];
    };
  };

  services = {
    openssh = {
      enable = true;
      openFirewall = true;

      ports = [ 22 ];

      settings = {
        AllowUsers = [ "mothmachine" ];
        PermitRootLogin = "no";
        # MaxAuthTries = 3;
        PasswordAuthentication = false;
        KexAlgorithms = [ "mlkem768x25519-sha256" ];
      };
    };
  };

  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };

    optimise = {
      automatic = true;
      dates = [ "03:45" ];
    };

    settings.experimental-features = [ "nix-command" "flakes" ];
  };

  system = {
    autoUpgrade = {
      enable = true;
      flake = "/etc/nixos/flake.nix";
      flags = [
        "--print-build-logs"
        "--commit-lock-file"
      ];
      dates = "02:00";
      randomizedDelaySec = "45min";
    };

    stateVersion = "26.05"; #DO NOT CHANGE
  };

  time.timeZone = "America/Los_Angeles";

  users = {
    mutableUsers = false;

    users = {
      mothmachine = {
        isNormalUser = true;
        linger = true;
        extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.

        # Good Luck!
        hashedPassword = "$6$lX0wQc8O6kpC3xpF$6jY37M2aYk7sr.PpDKD67DKBWhh9fGwYodmXPJysGKLVbPgDtRkVHCEGiE/QTit9OXs7dgWznZ16C6.ylZz2W1";
        openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHjWQIucMPzV59KLG/xflXqnwBOS5tlFsO+StQnS8NbI magdalenasolismusic@tutamail.com" ];
        packages = with pkgs; [
          tree
        ];
      };

      root.hashedPassword = "$6$lX0wQc8O6kpC3xpF$6jY37M2aYk7sr.PpDKD67DKBWhh9fGwYodmXPJysGKLVbPgDtRkVHCEGiE/QTit9OXs7dgWznZ16C6.ylZz2W1";
    };
  };
}
