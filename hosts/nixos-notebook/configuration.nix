{ config, lib, pkgs, inputs, ... }: {

  # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda"; # or "nodev" for efi only

  networking.hostName = "nixos-notebook"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Berlin";

  # Select internationalisation properties.
   services.xserver = {
     layout = "us";
     xkbVariant = ""; # Leave empty for standard QWERTZ
   };
   console.keyMap = "us";

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.hack
  ];

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.dave = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
  };

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    foot
    wofi
  
    noctalia

    hyprpaper
    opencode
    inputs.quickshell.packages.${pkgs.system}.default
  ];

  programs.hyprland.enable = true;
  programs.firefox.enable = true;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users.dave = ./home.nix;
  };

  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "25.11"; # Did you read the comment?

}

