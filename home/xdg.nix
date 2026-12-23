{ config, lib, ... }:

let
  home = config.home.homeDirectory;

  imageTypes = [
    "avif"
    "bmp"
    "gif"
    "heic"
    "heif"
    "jpeg"
    "jxl"
    "png"
    "tiff"
    "webp"
    "x-eps"
    "x-ico"
    "x-portable-bitmap"
    "x-portable-graymap"
    "x-portable-pixmap"
    "x-xbitmap"
    "x-xpixmap"
  ];
in
{
  xdg.mimeApps = {
    enable = true;
    defaultApplications =
      lib.genAttrs (map (t: "image/${t}") imageTypes) (_: [ "org.nomacs.ImageLounge.desktop" ])
      // { "inode/directory" = [ "pcmanfm-qt.desktop" ]; };
  };

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    setSessionVariables = true;

    desktop = "${home}/Escritorio";
    documents = "${home}/Documentos";
    download = "${home}/Descargas";
    music = "${home}/Música";
    pictures = "${home}/Imágenes";
    publicShare = "${home}/Público";
    templates = "${home}/Plantillas";
    videos = "${home}/Vídeos";
  };
}
