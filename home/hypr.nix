{ config, lib, pkgs, ... }:
let
  wallpaper = pkgs.fetchurl {
    url = "https://images.pexels.com/photos/1114896/pexels-photo-1114896.jpeg";
    hash = "sha256-mQkBGvBq3dx58K5PN2SAy4QYWXJiT08Ug80sLD90kCI=";
  };
in
{
  home.pointerCursor.enable = true;
  home.pointerCursor = {
    name = "nordzy-cursor-theme";
    package = pkgs.nordzy-cursor-theme;
    size = 24;
    gtk.enable = true;
    hyprcursor = {
      size = 24;
    };
  };

  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;
      wallpaper = [
        {
          monitor = "";
          path = "${wallpaper}";
        }
      ];
    };
  };

  home.file.".config/hypr/hyprland.lua" = { source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/.config/hypr/hyprland.lua"; };
  home.file.".config/hypr/config" = { source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/.config/hypr/config"; recursive = true; };
  home.file.".config/foot" = { source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/.config/foot"; recursive = true; };
}
