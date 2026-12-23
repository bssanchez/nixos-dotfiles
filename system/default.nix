{ pkgs, ... }:

{
  imports = [
    ./nix.nix
    ./locale.nix
    ./users.nix
    ./login.nix
    ./desktop.nix
    ./fonts.nix
    ./services.nix
    ./docker.nix
    ./globalprotect.nix
    ./forticlient.nix
  ];

  environment.systemPackages = with pkgs; [
    vim
    wget
    curl
    git
  ];

  programs.zsh.enable = true;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
  };
}
