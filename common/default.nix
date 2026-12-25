
{ config, lib, pkgs, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  console.keyMap = lib.mkDefault "de";

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Berlin";

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.dave = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
  };

  environment.systemPackages = with pkgs; [
    git wget curl vim gnumake gh
    htop ripgrep fzf nnn
    opencode
    zoxide
    gcc
    tmux
    jq
  ];

  programs.zsh.enable = true;
  programs.neovim.enable = true;
  programs.nix-ld.enable = true; # this is necessary for nvim and running eg. lsps in there

  users.defaultUserShell = pkgs.zsh;

  
}
