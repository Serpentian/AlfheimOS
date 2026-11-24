{ config, pkgs, ... }:

{
    # The module also enables Avahi discovery; the package includes xrizer/OpenComposite.
    services.wivrn = {
        enable = true;
        autoStart = true;
        openFirewall = true;
        highPriority = true;

        # Let Steam's container discover WiVRn's OpenXR runtime.
        steam.importOXRRuntimes = true;
        steam.package = config.programs.steam.package;
    };

    programs.steam.package = pkgs.steam.override {
        extraEnv.PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES = "1";
        extraProfile = ''
            # Share the directory so reconnecting the headset can replace the socket.
            # Steam's client and game containers both need access to it.
            if [ -n "$XDG_RUNTIME_DIR" ]; then
                mkdir -p "$XDG_RUNTIME_DIR/wivrn"
                export PRESSURE_VESSEL_FILESYSTEMS_RW="''${PRESSURE_VESSEL_FILESYSTEMS_RW:+$PRESSURE_VESSEL_FILESYSTEMS_RW:}$XDG_RUNTIME_DIR/wivrn"
            fi
        '';
    };
}
