# Custom DSH TUI theme derived from the active Stylix palette, so the TUI
# matches delta/bat/Morpho. Diff backgrounds come from the same helper delta
# uses for its plus/minus styles.
{ lib, colors, themeName }:
let
    # Blend two #rrggbb colors; percent is the weight of `b` (0..100).
    blend = a: b: percent: "#" + lib.concatMapStrings (offset: let
        channel = color: lib.fromHexString (builtins.substring offset 2 color);
        mixed = builtins.div
            ((100 - percent) * (channel a) + percent * (channel b)) 100;
    in lib.toLower (lib.fixedWidthString 2 "0" (lib.toHexString mixed))) [1 3 5];

    lighten = color: percent: blend color colors.base05 percent;

    # dsh-tui's animated sweep/MiniWake code parses theme colors with a
    # regex that only accepts `rgb(r,g,b)`, not `#rrggbb`. Emit rgb() strings
    # like the built-in themes so themed animations keep the Stylix color.
    toRgb = hex: let
        channel = offset: lib.fromHexString (builtins.substring offset 2 hex);
    in "rgb(${toString (channel 1)},${toString (channel 3)},${toString (channel 5)})";

    diff = import ../../../themes/lib/diff-colors.nix { inherit lib colors; };
    pine = blend colors.base0B colors.base0C 55;
in {
    name = themeName;
    displayName = "Stylix (${themeName})";
    base = "dark";

    colors = lib.mapAttrs (_: toRgb) {
        # Brand, focus, and activity
        accent = colors.base0D;
        accentShimmer = lighten colors.base0D 30;
        activity = colors.base0D;
        activityShimmer = lighten colors.base0D 30;
        permission = lighten colors.base0D 15;
        permissionShimmer = lighten colors.base0D 40;
        planMode = pine;
        ide = colors.base0D;
        promptBorder = colors.base03;
        promptBorderShimmer = colors.base0D;
        suggestion = lighten colors.base0D 30;
        remember = lighten colors.base0D 30;
        background = colors.base0D;
        professionalBlue = colors.base0D;

        # Body text and status
        text = colors.base05;
        inverseText = colors.base00;
        inactive = colors.base04;
        inactiveShimmer = lighten colors.base04 35;
        subtle = colors.base03;
        success = colors.base0C;
        error = colors.base08;
        warning = colors.base09;
        warningShimmer = lighten colors.base09 35;
        merged = colors.base0D;
        autoAccept = colors.base0D;
        chromeYellow = colors.base09;

        # Diffs: same backgrounds as delta's plus/minus styles; word colors
        # follow the Morpho OpenCode/Neovim additions (base0C for visibility).
        diffAdded = diff.addedBackground;
        diffAddedDimmed = diff.addedBackground;
        diffRemoved = diff.removedBackground;
        diffRemovedDimmed = diff.removedBackground;
        diffAddedWord = colors.base0C;
        diffRemovedWord = colors.base08;

        # Surfaces and panels
        toolCardBackground = colors.base01;
        toolCardBackgroundDim = blend colors.base00 colors.base01 55;
        presentCardWarm = blend colors.base00 colors.base09 25;
        presentCardTint = blend colors.base00 colors.base0D 35;
        inputBackground = colors.base00;
        userMessageBackgroundHover = blend colors.base02 colors.base0D 25;
        messageActionsBackground = colors.base02;
        selectionBg = blend colors.base02 colors.base0D 20;
        bashMessageBackgroundColor = colors.base01;
        memoryBackgroundColor = colors.base01;
        rate_limit_fill = colors.base0D;
        rate_limit_empty = colors.base02;

        # Tool names and status dots
        toolNameMutate = colors.base09;
        toolNameExec = colors.base0C;
        toolDotExec = pine;
        toolDotRead = colors.base0C;
        toolDotWrite = colors.base0D;
        toolDotWeb = blend colors.base0D colors.base0C 45;
        toolDotTask = colors.base08;
        bashBorder = colors.base0A;

        # Syntax highlighting, mirroring the Morpho bat theme
        syntaxKeyword = colors.base0C;
        syntaxString = colors.base09;
        syntaxComment = colors.base04;
        syntaxNumber = colors.base09;
        syntaxFunction = colors.base0A;
        syntaxType = colors.base0D;
        syntaxVariable = colors.base05;
        syntaxOperator = colors.base04;
        syntaxPunctuation = colors.base04;
        syntaxConstant = colors.base0A;

        # Context bar and effort ignition
        contextBarSystem = blend colors.base00 colors.base0D 25;
        contextBarPrompt = blend colors.base00 colors.base0D 40;
        contextBarAssistant = blend colors.base00 colors.base0D 55;
        contextBarThinking = blend colors.base00 colors.base0D 70;
        contextBarTools = blend colors.base00 colors.base0D 85;
        ignition = lighten colors.base0D 35;
        ignitionDim = blend colors.base00 colors.base0D 25;
        mascotBody = colors.base09;

        # Messages, fast mode, and subagents
        fastMode = colors.base09;
        fastModeShimmer = lighten colors.base09 35;
        userPromptLabel = colors.base0A;
        subagentBullet = colors.base0A;
        subagentDescription = colors.base05;
        subagentModel = colors.base04;
        subagentElapsed = colors.base04;
        subagentToolName = colors.base0D;
        subagentStatusRunning = colors.base0D;
        subagentStatusCompleted = colors.base0C;
        subagentStatusFailed = colors.base08;
    };
}
