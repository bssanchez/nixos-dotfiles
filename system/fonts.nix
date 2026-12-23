{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    corefonts
    nerd-fonts.fira-code
    nerd-fonts.fira-mono
    nerd-fonts.droid-sans-mono
    nerd-fonts.caskaydia-cove
    nerd-fonts.victor-mono

    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji

    (google-fonts.override { fonts = [ "YujiSyuku" ]; })
  ];
}
