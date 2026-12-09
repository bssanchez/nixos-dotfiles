{ pkgs, ... }:

let
  sddm-theme = pkgs.sddm-astronaut.override { embeddedTheme = "pixel_sakura"; };
in
{
  # hyprland.desktop (start-hyprland), no hyprland-uwsm.desktop: el paquete trae ambos
  # y sin esto sddm preselecciona el uwsm por orden alfabético.
  services.displayManager.defaultSession = "hyprland";

  services.displayManager.sddm = {
    enable = true;
    wayland = {
      enable = true;
      compositor = "weston";
    };
    autoNumlock = true;
    enableHidpi = true;
    theme = "sddm-astronaut-theme";
    settings.Theme = {
      Current = "sddm-astronaut-theme";
      CursorTheme = "Ayru";
      CursorSize = 24;
    };
    extraPackages = [ sddm-theme ];
  };

  environment.systemPackages = [
    sddm-theme
    pkgs.kdePackages.qtmultimedia
  ];
}
