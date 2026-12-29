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
                "@deepseek-harness-tui/dsh-tui@0.22.1"
                "dsh-session-cleanup@0.3.1"
            ];
            specsHash = "sha256-l/7fMVkgsc0TtMws+qmPu7JGRdM2YTPavI6+jOYKWFQ=";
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
    home.sessionVariables.LOCAL_LLAMA_API_KEY = "local";
}
