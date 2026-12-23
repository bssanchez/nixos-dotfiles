{ pkgs, gazelle, ... }:

let
  nix-search = pkgs.writeShellApplication {
    name = "nix-search";
    runtimeInputs = with pkgs; [
      fzf
      nix-search-tv
    ];
    text = builtins.readFile "${pkgs.nix-search-tv.src}/nixpkgs.sh";
  };
in
{
  programs.gazelle = {
    enable = true;
    settings.theme = "user-theme";
  };

  home.packages = with pkgs; [
    # Apps
    # VA-API encoding on this AMD GPU sends blank frames when screen sharing over WebRTC
    (brave.override { commandLineArgs = "--disable-accelerated-video-encode"; })
    file-roller
    firefox
    nomacs
    onlyoffice-desktopeditors
    pcmanfm
    rustdesk
    slack
    transmission_4-qt
    vlc
    vscode-fhs

    # CLI
    awscli2
    bottom
    duf
    eza
    gazelle.packages.${pkgs.stdenv.hostPlatform.system}.default
    jq
    lazygit
    nix-search
    rar
    ripgrep
    tmux
    unzip
    yt-dlp
    zip

    # Dev
    claude-code
    dbeaver-bin
    gcc
    gnumake
    libxml2
    neovim
    nixfmt
    nodejs
    python3
    tree-sitter
  ];
}
