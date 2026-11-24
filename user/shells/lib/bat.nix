{config, pkgs, settings, lib, ...}: let
    colors = config.lib.stylix.colors.withHashtag;
    rule = scope: foreground: fontStyle: {
        inherit scope;
        settings = { inherit foreground fontStyle; };
    };
in {
    programs.bat = {
        enable = true;
        config = {};

        # Delta shares bat's theme cache. Match Morpho's Rosé Pine overrides
        # in editors/neovim/colorscheme/morpho.nix, including its token colors.
        themes.morpho = lib.mkIf (settings.theme == "morpho") {
            src = pkgs.writeText "morpho.tmTheme" (lib.generators.toPlist {
                escape = true;
            } {
                name = "Morpho (Neovim)";
                settings = [
                    {
                        settings = {
                            foreground = colors.base05;
                            background = colors.base00;
                            selection = colors.base02;
                            fontStyle = "";
                        };
                    }
                    (rule "comment" colors.base04 "")
                    (rule "variable" colors.base05 "")
                    (rule "constant, string" colors.base09 "")
                    (rule "constant.language.boolean, constant.language.bool"
                        colors.base0A "")
                    (rule "keyword" colors.base0C "")
                    (rule "storage, entity.name.type, entity.name.class, support.type, support.class, entity.other.inherited-class"
                        colors.base0D "")
                    (rule "storage.type, support.type" colors.base0D "bold")
                    (rule "entity.name.function, variable.function"
                        colors.base0A "")
                    (rule "support.function" colors.base0A "bold")
                    (rule "variable.other.member, variable.other.property"
                        colors.base0D "")
                    (rule "variable.parameter, entity.other.attribute-name"
                        colors.base0B "")
                    (rule "variable.language" colors.base08 "bold")
                    (rule "keyword.operator, punctuation" colors.base04 "")
                    (rule "punctuation.definition.string" colors.base09 "")
                    (rule "meta.preprocessor, keyword.control.directive, punctuation.definition.directive"
                        colors.base0B "")
                    (rule "keyword.control.import, keyword.control.include"
                        colors.base0C "")
                    (rule "string.regexp" colors.base0B "")
                    (rule "constant.character.escape" colors.base0C "")
                    (rule "entity.name.tag" colors.base0D "")
                    (rule "markup.heading" colors.base0D "bold")
                    (rule "markup.raw, markup.inline.raw" colors.base09 "")
                    (rule "markup.underline.link" colors.base0D "underline")
                    (rule "markup.bold" colors.base05 "bold")
                    (rule "markup.italic" colors.base05 "")
                    (rule "markup.inserted" colors.base0B "")
                    (rule "markup.deleted, invalid" colors.base08 "")
                ];
            });
        };
    };
}
