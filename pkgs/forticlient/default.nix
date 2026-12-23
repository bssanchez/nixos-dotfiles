{
  stdenvNoCC,
  fetchurl,
  dpkg,
  buildFHSEnv,
  writeShellScript,
}:

let
  version = "7.4.9.1939";

  # Left unpatched: binaries hardcode /usr/bin/* tools and write into their own
  # install dir, so they run from a mutable /opt/forticlient inside an FHS env.
  unwrapped = stdenvNoCC.mkDerivation {
    pname = "forticlient-unwrapped";
    inherit version;

    src = fetchurl {
      url = "https://repo.fortinet.com/repo/forticlient/7.4/ubuntu22/pool/non-free/f/forticlient/forticlient_${version}_amd64.deb";
      hash = "sha256-2HHu/V0tneglVZ7BdivuSpZ+Mv45uFKbCJfxuxzX1+o=";
    };

    nativeBuildInputs = [ dpkg ];
    unpackPhase = "dpkg-deb --fsys-tarfile $src | tar -x --no-same-owner --no-same-permissions";
    installPhase = ''
      mkdir -p $out
      cp -a opt usr $out/
    '';
    dontFixup = true;
  };
in
buildFHSEnv {
  name = "forticlient-fhs";

  targetPkgs =
    pkgs: with pkgs; [
      # Daemons
      glib
      libsecret
      libuuid
      stdenv.cc.cc.lib
      systemd
      zlib

      # Tools called by absolute /usr/bin path
      acl
      bash
      coreutils
      desktop-file-utils
      gawk
      gnugrep
      gnused
      gzip
      iproute2
      iptables
      kmod
      networkmanager
      nss.tools
      procps
      psmisc
      util-linux
      which
      xdg-utils

      # Tray and Electron GUI
      alsa-lib
      at-spi2-atk
      at-spi2-core
      atk
      cairo
      cups
      dbus
      expat
      gtk3
      libayatana-appindicator
      libdrm
      libgbm
      libnotify
      libxkbcommon
      nspr
      nss
      pango
      libx11
      libxcb
      libxcomposite
      libxcursor
      libxdamage
      libxext
      libxfixes
      libxi
      libxrandr
      libxrender
      libxscrnsaver
      libxtst
    ];

  runScript = writeShellScript "forticlient-exec" ''exec "$@"'';

  passthru = { inherit unwrapped version; };
}
