{
  flake.modules.nixos.common =
    {
      pkgs,
      config,
      lib,
      ...
    }:

    let
      cfg = config.modules.system.dev.environments;
    in
    {
      options.modules.system.dev.environments = {
        enable = lib.mkEnableOption "Enable global development tools and libraries";
      };

      config = lib.mkIf cfg.enable {

        # Nix-ld
        programs.nix-ld = {
          enable = true;
          libraries = with pkgs; [
            # general
            stdenv.cc.cc.lib
            openssl
            curl
            util-linux
            icu
            libunwind
            libuuid
            zlib

            # electron / cypress
            glib
            nss
            nspr
            dbus
            atk
            at-spi2-atk
            at-spi2-core
            cups
            libdrm
            expat
            libxkbcommon
            pango
            cairo
            alsa-lib
            mesa
            libgbm
            gtk3
            gdk-pixbuf
            libx11
            libxcomposite
            libxdamage
            libxext
            libxfixes
            libxrandr
            libxcb
            libxscrnsaver
            libxtst
            libxshmfence
            systemd
          ];
        };
      };
    };
}
