{ config, lib, pkgs, inputs, ... }:
{
  # Select internationalisation properties.
   services.xserver = {
     layout = "us";
     xkbVariant = ""; # Leave empty for standard QWERTZ
   };


  fonts.packages = with pkgs; [
    nerd-fonts.hack
  ];

  environment.systemPackages = with pkgs; [
    foot
    noctalia
    hyprpaper
    inputs.quickshell.packages.${pkgs.system}.default
  ];

  programs.hyprland.enable = true;
}
