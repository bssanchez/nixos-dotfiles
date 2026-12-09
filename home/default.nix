{
  imports = [
    ./packages.nix
    ./desktop.nix
    ./theme.nix
    ./xdg.nix
    ./dotfiles.nix
    ./services.nix
    ./shell/zsh.nix
    ./shell/tools.nix
  ];

  home.username = "kid_goth";
  home.homeDirectory = "/home/kid_goth";
  home.stateVersion = "25.11";

  home.sessionPath = [
    "$HOME/.local/bin"
    "$HOME/.local/share/nvim/mason/bin"
    "$HOME/.cerberus/bin"
  ];
}
