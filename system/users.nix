{ pkgs, ... }:

{
  users.users.kid_goth = {
    isNormalUser = true;
    shell = pkgs.zsh;
    home = "/home/kid_goth";
    createHome = false;
    extraGroups = [
      "wheel"
      "power"
      "network"
      "users"
      "storage"
      "lp"
      "disk"
      "audio"
      "video"
      "docker"
    ];
  };
}
