{ config, lib, pkgs, inputs, settings, ...}: let
    colors = config.lib.stylix.colors.withHashtag;
    diff = import ../../themes/lib/diff-colors.nix { inherit lib colors; };
    darkColors = {
        diffAddedBg = diff.addedBackground;
        diffRemovedBg = diff.removedBackground;
        diffContextBg = colors.base00;
        diffAddedLineNumberBg = "diffAddedBg";
        diffRemovedLineNumberBg = "diffRemovedBg";
        diffContext = colors.base05;
        diffHunkHeader = colors.base04;
        diffLineNumber = colors.base04;
        syntaxVariable = colors.base05;
        markdownCodeBlock = colors.base05;
        markdownBlockQuote = colors.base04;
    } // lib.optionalAttrs (settings.theme == "morpho") {
        # Follow the Morpho syntax colors used by bat and delta.
        syntaxString = colors.base09;
        syntaxKeyword = colors.base0C;
        syntaxFunction = colors.base0A;
        syntaxType = colors.base0D;
        syntaxOperator = colors.base04;
        syntaxPunctuation = colors.base04;
        markdownCode = colors.base09;

        # Morpho's usual addition color is too dark for small text and + signs.
        diffAdded = colors.base0C;
        diffHighlightAdded = "diffAdded";
    };
in {
    programs.opencode = {
        enable = true;
        # package = inputs.opencode.packages.${pkgs.stdenv.hostPlatform.system}.opencode;
        # Keep Stylix's theme while it still targets OpenCode 1's tui.json.
        tui = lib.mkForce {};
        cli.theme.name = lib.mkIf config.stylix.targets.opencode.enable "stylix";
        cli.diffs.view = "unified";
        themes.stylix.theme = lib.mkIf config.stylix.targets.opencode.enable
            (lib.mapAttrs (_: color: { dark = lib.mkForce color; }) darkColors);
        # cli.session.thinking = "show";
    };

    home.packages = with pkgs; [
        # claude-code
        deepseek-harness
        # inputs.codex.packages.${pkgs.stdenv.hostPlatform.system}.default
        codex
    ];
}
