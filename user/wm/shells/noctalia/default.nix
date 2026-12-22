{config, settings, lib, ...}: let
    themeDetails = settings.themeDetails;
    profileDetails = settings.profileDetails;
    palette = {
        version = 2;
        base = "Stylix";
        dark = {
            primary = "#${config.lib.stylix.colors.base0D}";
            on_primary = "#${config.lib.stylix.colors.base00}";
            # Noctalia uses the secondary role for focus rings (launcher search,
            # selected rows), so keep it purple instead of base0A (rose).
            secondary = "#${config.lib.stylix.colors.base0D}";
            on_secondary = "#${config.lib.stylix.colors.base00}";
            tertiary = "#${config.lib.stylix.colors.base0C}";
            on_tertiary = "#${config.lib.stylix.colors.base00}";
            error = "#${config.lib.stylix.colors.base08}";
            on_error = "#${config.lib.stylix.colors.base00}";
            surface = "#${config.lib.stylix.colors.base00}";
            on_surface = "#${config.lib.stylix.colors.base05}";
            surface_container = "#${config.lib.stylix.colors.base01}";
            on_surface_variant = "#${config.lib.stylix.colors.base05}";
            outline_variant = "#${config.lib.stylix.colors.base04}";
            hover = "#${config.lib.stylix.colors.base02}";
            on_hover = "#${config.lib.stylix.colors.base05}";

            terminal = {
                background = "#${config.lib.stylix.colors.base00}";
                foreground = "#${config.lib.stylix.colors.base05}";

                cursor = "#${config.lib.stylix.colors.base05}";
                cursor_text = "#${config.lib.stylix.colors.base00}";

                selection_bg = "#${config.lib.stylix.colors.base02}";
                selection_fg = "#${config.lib.stylix.colors.base05}";

                normal = {
                    black = "#${config.lib.stylix.colors.base00}";
                    red = "#${config.lib.stylix.colors.base08}";
                    green = "#${config.lib.stylix.colors.base0B}";
                    yellow = "#${config.lib.stylix.colors.base0A}";
                    blue = "#${config.lib.stylix.colors.base0D}";
                    magenta = "#${config.lib.stylix.colors.base0E}";
                    cyan = "#${config.lib.stylix.colors.base0C}";
                    white = "#${config.lib.stylix.colors.base05}";
                };

                bright = {
                    black = "#${config.lib.stylix.colors.base03}";
                    red = "#${config.lib.stylix.colors.base08}";
                    green = "#${config.lib.stylix.colors.base0B}";
                    yellow = "#${config.lib.stylix.colors.base0A}";
                    blue = "#${config.lib.stylix.colors.base0D}";
                    magenta = "#${config.lib.stylix.colors.base0E}";
                    cyan = "#${config.lib.stylix.colors.base0C}";
                    white = "#${config.lib.stylix.colors.base07}";
                };
            };
        };
    };
in {
    programs.noctalia = {
        enable = true;
        customPalettes.stylix = palette;
        settings = {
            # configure options
            theme = {
                source = "custom";
                custom_palette = "stylix";
            };
            accessibility = {
                ui_scale = 1.4;
            };
            lockscreen = {
                blur_intensity = 0.0;
                tint_intensity = 0.0;
                transition = ["crt"];
            };
            shell = {
                font_family = themeDetails.font;
                avatar_path = themeDetails.avatar;
                screenshot = {
                    directory = "~/Media/Pictures/Screenshots";
                };
                panel = {
                    clipboard_placement = "attached";
                    open_near_click_clipboard = true;
                    open_near_click_control_center = true;
                };
                launcher = {
                    categories = false;
                    layout = "simple";
                };
            };
            widget = {
                launcher = {
                    glyph = "skull";
                    scale = 1.25;
                };
                keyboard_layout = {
                    show_glyph = false;
                };
                media = {
                    hide_album_art = true;
                };
                volume = {
                    show_label = false;
                };
                spacer_default = {
                    type = "spacer";
                    length = 15;
                };
                workspaces = {
                    style = "minimal";
                    occupied_color = "on_surface";
                    scale = 1.2;
                };
                audio_visualizer = {
                    width = 120;
                };
                tray = {
                    drawer = true;
                };
                sway-mode = {
                    glyph = "";
                };
            };
            location = {
                auto_locate = false;
                address = "Moscow, RU";
            };
            osd = {
                orientation = "horizontal";
                position = "top_center";
                kinds = {
                    keyboard_layout = false;
                };
            };
            bar.default = {
                scale = 1.4;
                thickness = 40;
                margin_edge = 0;
                margin_ends = 0;
                start = [
                    "launcher"
                    "spacer_default"
                    "media"
                ];
                center = [
                    "audio_visualizer"
                    "workspaces"
                    "audio_visualizer"
                ];
                end = [
                    "tray"
                    "sway-mode"
                    "keyboard_layout"
                    "notifications"
                    "clipboard"
                    "volume"
                    "battery"
                    "spacer_default"
                    "clock"
                ];
            };
            wallpaper = {
                enabled = true;
                directory = "${settings.dotfilesDir}/non-nix/wallpapers";
                monitors =
                    {
                        "${profileDetails.monitorsPosition.center}" = {
                            path = themeDetails.wallpaper.center;
                        };
                    }
                    // lib.optionalAttrs (profileDetails.monitorsPosition.left != null) {
                        "${profileDetails.monitorsPosition.left}" = {
                            path = themeDetails.wallpaper.left;
                        };
                    }
                    // lib.optionalAttrs (profileDetails.monitorsPosition.right != null) {
                        "${profileDetails.monitorsPosition.right}" = {
                            path = themeDetails.wallpaper.right;
                        };
                    };
            };
            plugins.enabled = [
                "noctalia/kaomoji"
                "ismay/sway-mode"
            ];
        };
    };
}
