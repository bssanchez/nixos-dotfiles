{
  imports = [
    ./hardware-configuration.nix
    ./power.nix
    ../../system
  ];

  networking.hostName = "enma-ai";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.tmp.useTmpfs = true;
  systemd.services.nix-daemon.environment.TMPDIR = "/var/tmp";

  boot.initrd.availableKernelModules = [
    "nvme"
    "xhci_pci"
    "ahci"
    "usbhid"
    "usb_storage"
    "sd_mod"
  ];

  boot.initrd.luks.devices = {
    luksystem.device = "/dev/disk/by-uuid/10436ff8-553a-4450-b8c3-0811a4fb416e";
    luksdata.device = "/dev/disk/by-uuid/325cf63e-4d88-4710-8028-b08d2464e6a8";
  };

  system.stateVersion = "25.11"; # Initial install state 20260402
}
