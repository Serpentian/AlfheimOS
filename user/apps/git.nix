{ config, lib, settings, ...}: let
    colors = config.lib.stylix.colors.withHashtag;
    deltaCommand = lib.getExe config.programs.delta.package;
    blend = background: accent: percent: "#" + lib.concatMapStrings (offset: let
        channel = color: lib.fromHexString (builtins.substring offset 2 color);
        mixed = builtins.div
            ((100 - percent) * (channel background) + percent * (channel accent)) 100;
    in lib.toLower (lib.fixedWidthString 2 "0" (lib.toHexString mixed))) [1 3 5];
    # Dim the existing diff shade, then tint removals relative to that shade.
    diffBackground = blend colors.base01 "#000000" 20;
    removedBackground = blend diffBackground colors.base08 10;
in {
    programs.git = {
        enable = true;
        # Override Delta's default filter to preserve git add -p's patch text.
        iniContent.interactive.diffFilter = lib.mkForce
            "DELTA_FEATURES=+interactive ${deltaCommand} --color-only";
        settings = {
            url = {
                "git@github.com:tarantool" = {
                    insteadOf = "https://github.com/tarantool";
                };
            };
            core.editor = settings.preferredEditor;
            user = {
                name = "Nikita Zheleztsov";
                email = "n.zheleztsov@proton.me";
            };
            stash = {
                showPatch = true;
            };
        };
    };

    programs.delta = {
        enable = true;
        enableGitIntegration = true;
        options = {
            features = "stylix";
            interactive = {
                line-numbers = false;
                navigate = false;
            };
            stylix = {
                navigate = true;
                line-numbers = true;
                keep-plus-minus-markers = true;
                dark = config.stylix.polarity == "dark";
                light = config.stylix.polarity == "light";
                true-color = "always";

                # Morpho matches Neovim; other schemes use bat's Stylix theme.
                syntax-theme = if config.programs.bat.enable
                    then if config.programs.bat.themes ? morpho
                        then "morpho"
                        else config.programs.bat.config.theme or "base16"
                    else "base16";
                minus-style = "syntax ${removedBackground}";
                minus-emph-style = "ul ${colors.base08} ${removedBackground}";
                plus-style = "syntax ${diffBackground}";
                plus-emph-style = "ul ${colors.base0B} ${diffBackground}";
                commit-style = "bold ${colors.base0D}";
                commit-decoration-style = "none";
                file-style = "omit";
                hunk-header-style = "file line-number syntax";
                hunk-header-decoration-style = "none";
                line-numbers-left-style = colors.base03;
                line-numbers-right-style = colors.base03;
                line-numbers-zero-style = colors.base03;
                line-numbers-minus-style = colors.base08;
                line-numbers-plus-style = colors.base0B;
            };
        };
    };

    programs.lazygit = {
        enable = true;
        settings = {
            os.editPreset = settings.preferredEditor;
            gui = {
                switchTabsWithPanelJumpKeys = true;
                colorScheme = if config.stylix.polarity == "either"
                    then "auto" else config.stylix.polarity;
            };
            git.diffRenderers = [
                {
                    name = "delta";
                    colorArg = "always";
                    command = "${deltaCommand} --paging=never --width={{width}}";
                }
            ];
        };
    };
}
