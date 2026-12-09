{ lib, ... }:

{
  boot.kernel.sysctl."net.ipv4.ip_forward" = 1;

  virtualisation.docker.rootless = {
    enable = true;
    setSocketVariable = true;
  };

  systemd.user.services.docker = {
    enable = true;
    wantedBy = lib.mkForce [ ];
  };
}
