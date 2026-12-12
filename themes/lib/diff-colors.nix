{ lib, colors }: let
    blend = background: accent: percent: "#" + lib.concatMapStrings (offset: let
        channel = color: lib.fromHexString (builtins.substring offset 2 color);
        mixed = builtins.div
            ((100 - percent) * (channel background) + percent * (channel accent)) 100;
    in lib.toLower (lib.fixedWidthString 2 "0" (lib.toHexString mixed))) [1 3 5];

    addedBackground = blend colors.base01 "#000000" 20;
in {
    inherit addedBackground;
    removedBackground = blend addedBackground colors.base08 10;
}
