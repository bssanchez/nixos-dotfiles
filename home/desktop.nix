{ pkgs, ... }:

{
  services.cliphist.enable = true;

  home.sessionVariables.QML2_IMPORT_PATH = "${pkgs.kdePackages.qt5compat}/lib/qt-6/qml:$QML2_IMPORT_PATH";

  home.packages = with pkgs; [
    hypridle
    hyprlock
    rofi
    wlogout
    wl-clipboard

    grim
    slurp
    wf-recorder

    bluetui
    cava
    wdisplays
    wiremix
  ];
}
