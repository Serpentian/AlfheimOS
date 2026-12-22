{ inputs, pkgs, lib, config, settings, ... }: let
    dshTheme = import ./theme.nix {
        inherit lib;
        colors = config.lib.stylix.colors.withHashtag;
        themeName = settings.theme;
    };
in {
    programs.dsh = {
        enable = true;
        package = inputs.dsh-nix.packages.${pkgs.stdenv.hostPlatform.system}.dsh;
        profiles.dsh-tui = {
            plugins = [
                "@deepseek-ai/dsh-base"
                "@deepseek-harness-tui/dsh-tui@0.21.3"
                "dsh-session-cleanup@0.3.1"
            ];
            specsHash = "sha256-sfbYfyGj/fc1cUK+1/IUW26d8kdm5NDPrGK0LeiC3xI=";
            userPatchesFile = builtins.path {
                path = ./cordis.patch.yml;
                name = "cordis.patch.yml";
            };
        };
    };

    # Keep DSH TUI colors consistent with the Stylix palette used by
    # delta/bat/OpenCode. Pin the theme id via env because `/theme` writes
    # ~/.dsh-tui/theme.json at runtime.
    home.file.".dsh-tui/themes/${dshTheme.name}.json".text =
        builtins.toJSON dshTheme;
    home.sessionVariables.DSH_TUI_THEME = dshTheme.name;
}
