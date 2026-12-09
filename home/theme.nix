{ pkgs, ... }:

let
  accent = "lavender";
  gtkTheme = variant: pkgs.catppuccin-gtk.override { inherit variant; accents = [ accent ]; };
  kvantumTheme = variant: pkgs.catppuccin-kvantum.override { inherit variant accent; };
  kvantumDir = variant: "Kvantum/catppuccin-${variant}-${accent}";
in
{
  catppuccin = {
    enable = true;
    autoEnable = false;
    flavor = "mocha";
  };

  home.sessionVariables = {
    XDG_DATA_DIRS = "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}:$XDG_DATA_DIRS";
    QT_QPA_PLATFORMTHEME = "qt6ct";
    QT_STYLE_OVERRIDE = "kvantum";
  };

  xdg.configFile = {
    ${kvantumDir "mocha"}.source = "${kvantumTheme "mocha"}/share/${kvantumDir "mocha"}";
    ${kvantumDir "latte"}.source = "${kvantumTheme "latte"}/share/${kvantumDir "latte"}";
  };

  home.packages = with pkgs; [
    (gtkTheme "mocha")
    (gtkTheme "latte")
    (kvantumTheme "mocha")
    (kvantumTheme "latte")
    papirus-icon-theme
    hicolor-icon-theme

    dconf
    glib
    gsettings-desktop-schemas
    gtk3
    gtk4
    nwg-look

    kdePackages.qt6ct
    kdePackages.qt5compat
    kdePackages.qtstyleplugin-kvantum
    kdePackages.qtsvg
    kdePackages.qtwayland
    libsForQt5.qt5ct
    libsForQt5.qtstyleplugin-kvantum
    libsForQt5.qtwayland
  ];
}
