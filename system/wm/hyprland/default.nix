{ inputs, config, pkgs, ... }: let
    shell = "noctalia";
in {
    imports = [
        ../common/wayland.nix
        ../shells/${shell}.nix
    ];

    programs = {
        hyprland = {
            enable = true;
            xwayland.enable = true;
            # package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.default;
            # portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
            package = pkgs.hyprland;
            portalPackage = pkgs.xdg-desktop-portal-hyprland;
        };
    };

    nix.settings = {
        substituters = ["https://hyprland.cachix.org"];
        trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="];
    };

    # xdg.portal = {
    #     enable = true;
    #     xdgOpenUsePortal = true;
    #     config = {
    #         hyprland.default = ["hyprland"];
    #     };
    # };
}
