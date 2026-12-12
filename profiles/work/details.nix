{...}:
rec {
    hyprlandMonitors = [
        "eDP-1,2560x1600@60,0x0, 1.25"
    ];
    swayMonitors = {
        eDP-1 = {
            mode = "2560x1440";
            position = "0 0";
            scale = "1.6";
        };
        DP-3 = {
            mode = "2560x1440";
            position = "1600 0";
            scale = "1";
        };
        HDMI-A-1 = {
            mode = "2560x1440";
            position = "4160 0";
            scale = "1";
        };
    };
    monitorsPosition = {
        left = "eDP-1";
        center = "DP-3";
        right = "HDMI-A-1";
    };
}
