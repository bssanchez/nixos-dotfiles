{ config, ... }:

{
  systemd.user.services.battery-log = {
    Unit.Description = "Sample battery state for diagnosing abrupt drops";
    Service = {
      ExecStart = "${config.home.homeDirectory}/.local/bin/battery-log";
      Restart = "always";
    };
    Install.WantedBy = [ "default.target" ];
  };
}
