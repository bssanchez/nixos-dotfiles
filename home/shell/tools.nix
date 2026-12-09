{ pkgs, ... }:

let
  fdOpts = "--hidden --follow --exclude .git";
in
{
  programs.bat.enable = true;
  programs.fastfetch.enable = true;

  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    shellWrapperName = "y";
  };

  # `z <frag>` salta, `zi` interactivo con fzf
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  # Ctrl-R (historial), Ctrl-T (archivos), Alt-C (cd)
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    defaultCommand = "fd --type f ${fdOpts}";
    fileWidget.command = "fd --type f ${fdOpts}";
    changeDirWidget.command = "fd --type d ${fdOpts}";
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  home.packages = [ pkgs.fd ];
}
