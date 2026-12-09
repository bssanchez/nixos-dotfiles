{ pkgs, ... }:

let
  fct = pkgs.callPackage ../pkgs/forticlient { };
  fhs = "${fct}/bin/forticlient-fhs";
  dir = "/opt/forticlient";
  state = "/var/lib/forticlient";

  # Mirrors the deb postinst. Copies only on version change so EMS registration
  # state written into ${dir} survives restarts.
  install = pkgs.writeShellScript "forticlient-install" ''
    set -eu
    if [ "$(cat ${dir}/.nix-version 2>/dev/null)" != "${fct.version}" ]; then
      mkdir -p ${dir}
      ${pkgs.rsync}/bin/rsync -a --chmod=u+w ${fct.unwrapped}/opt/forticlient/ ${dir}/
      echo ${fct.version} > ${dir}/.nix-version
    fi
    mkdir -p -m 755 ${state} /etc/forticlient /var/log/forticlient
    [ -f ${state}/config.db ] || cp ${dir}/.config.db.init ${state}/config.db
    chmod 600 ${state}/config.db
  '';

  cli = pkgs.writeShellScriptBin "forticlient" ''exec ${fhs} ${dir}/forticlient-cli "$@"'';
  gui = pkgs.writeShellScriptBin "forticlient-gui" ''exec ${fhs} ${dir}/gui/FortiClient "$@"'';

  icons = pkgs.runCommand "forticlient-icons" { } ''
    mkdir -p $out/share
    cp -r ${fct.unwrapped}/usr/share/icons $out/share/
  '';

  desktopEntry = pkgs.makeDesktopItem {
    name = "forticlient";
    desktopName = "FortiClient";
    exec = "forticlient-gui";
    icon = "forticlient";
    categories = [ "Network" ];
  };

  # Handles the fabricagent:// links used for EMS invitations.
  registerEntry = pkgs.makeDesktopItem {
    name = "forticlient-register";
    desktopName = "Register with FortiClient";
    exec = "forticlient-gui %u";
    noDisplay = true;
    mimeTypes = [ "x-scheme-handler/fabricagent" ];
  };
in
{
  environment.systemPackages = [
    cli
    gui
    icons
    desktopEntry
    registerEntry
  ];

  systemd.services.forticlient = {
    description = "FortiClient Scheduler";
    requires = [ "dbus.service" ];
    after = [ "dbus.service" "network.target" ];
    startLimitIntervalSec = 300;
    startLimitBurst = 30;
    serviceConfig = {
      ExecStartPre = install;
      ExecStart = "${fhs} ${dir}/fctsched";
      Restart = "always";
      RestartSec = 5;
      KillMode = "mixed";
    };
  };

  systemd.user.services.fortitray = {
    description = "FortiClient tray";
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${fhs} ${dir}/fortitraylauncher";
      Restart = "on-failure";
    };
  };
}
