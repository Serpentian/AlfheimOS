{...}:
rec {
    hyprlandMonitors = [
        "eDP-1,preferred,0x0,1.2"
    ];
    swayMonitors = {
        eDP-1 = {
            mode = "1920x1080";
            position = "0 0";
            scale = "1.2";
        };
        DP-1 = {
            mode = "2560x1440";
            position = "1600 0";
            scale = "1";
        };
        DP-2 = {
            mode = "2560x1440";
            position = "4160 0";
            scale = "1";
        };
    };
    monitorsPosition = {
        left = "eDP-1";
        center = "DP-1";
        right = "DP-2";
    };
}
