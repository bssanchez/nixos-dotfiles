{ config, lib, ... }:

let
  dotfiles = "${config.home.homeDirectory}/.nix-dotfiles/configs";
  link = path: { source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${path}"; };

  configDirs = [
    "hypr"
    "kitty"
    "quickshell"
    "rofi"
    "mako"
    "nvim"
    "wlogout"
    "git/ignore"
  ];

  # name in ~/.local/bin -> file in configs/local-bins
  localBins = {
    "wallpaper-rotate.sh" = "wallpaper-rotate.sh";
    "theme-switcher.sh" = "theme-switcher.sh";
    "byzanz-gui" = "byzanz-gui";
    "byzanz-gui-region" = "byzanz-gui-region";
    "power-report" = "power-report.sh";
    "battery-log" = "battery-log.sh";
  };

  # Linked per skill because <profile>/skills/synced is managed by claude.ai.
  claudeProfiles = [ ".claude" ".claude-lain" ".claude-navi" ];
  skills = builtins.attrNames (builtins.readDir ../configs/agents/skills);
  skillLinks = lib.listToAttrs (
    lib.concatMap (profile:
      map (skill: lib.nameValuePair "${profile}/skills/${skill}" (link "agents/skills/${skill}")) skills
    ) claudeProfiles
  );
in
{
  xdg.configFile = lib.genAttrs configDirs link;

  home.file =
    lib.mapAttrs' (name: file: lib.nameValuePair ".local/bin/${name}" (link "local-bins/${file}")) localBins
    // skillLinks
    // {
      ".agents/skills" = link "agents/skills";
      ".agents/.skill-lock.json" = link "agents/.skill-lock.json";
      ".tmux.conf" = link "tmux.conf";
    };
}
