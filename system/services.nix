{ lib, ... }:

{
  networking.networkmanager.enable = true;
  services.resolved.enable = true;
  programs.nm-applet = {
    enable = true;
    indicator = true;
  };

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings.General.FastConnectable = true;
  };

  boot.extraModprobeConfig = ''
    options btusb enable_autosuspend=0
  '';

  services.libinput.enable = true;
  services.printing.enable = true;

  services.udisks2.enable = true;
  services.gvfs.enable = true;
  services.devmon.enable = true;

  services.dbus.implementation = "dbus"; # dbus-broker migration causes a black screen
  security.polkit.enable = true;

  programs.ssh.startAgent = true;
  systemd.user.services.ssh-agent.wantedBy = lib.mkForce [ ];
}
