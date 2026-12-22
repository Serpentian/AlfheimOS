{ inputs, pkgs, ... }: {
    programs.dsh = {
        enable = true;
        package = inputs.dsh-nix.packages.${pkgs.stdenv.hostPlatform.system}.dsh;
        profiles.dsh-tui = {
            plugins = [
                "@deepseek-ai/dsh-base"
                "@deepseek-harness-tui/dsh-tui@0.21.3"
            ];
            specsHash = "sha256-vBtkl5TvofevdKLvrZSaR95oiEZIIqTOtbKjLjdKRt4=";
            userPatchesFile = builtins.path {
                path = ./cordis.patch.yml;
                name = "cordis.patch.yml";
            };
        };
    };
}
