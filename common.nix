
{ config, lib, pkgs, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  environment.systemPackages = with pkgs; [
    git wget curl vim gnumake gh
    htop ripgrep fzf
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
