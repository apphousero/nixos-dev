{
  pkgs,
  lib,
  ...
}:
{
  imports = [
    ./common.nix
  ];
  nixos-dev.nixvim.dotnet.enable = lib.mkDefault false;
  nixos-dev.nixvim.clangd.enable = lib.mkDefault false;

  environment.systemPackages = with pkgs; [
    # ping but with graph
    gping
  ];

  # Select internationalisation properties.
  console.keyMap = lib.mkDefault "us";

  networking = {
    firewall = {
      enable = lib.mkDefault true;
    };
  };

  users.users = {
    # Disable root login
    root.hashedPassword = lib.mkDefault "!";
  };

  security.sudo.wheelNeedsPassword = lib.mkDefault false;

  # Configure fail2ban
  services = {
    fail2ban = {
      enable = lib.mkDefault true;
      maxretry = lib.mkDefault 10;
      ignoreIP = [
        "127.0.0.1/8"
      ];
      bantime = lib.mkDefault "1h";
      bantime-increment = {
        enable = lib.mkDefault true;
        multipliers = "1 2 4 8 16 32 64";
        maxtime = "168h";
        overalljails = true;
      };
    };
    openssh = {
      #enable = lib.mkDefault true;
      settings = {
        PermitRootLogin = lib.mkDefault "no";
        PasswordAuthentication = lib.mkDefault false;
        KbdInteractiveAuthentication = lib.mkDefault false;
      };
    };
  };
}
