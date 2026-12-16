{ inputs, pkgs, ... }: {
    programs.dsh = {
        enable = true;
        package = inputs.dsh-nix.packages.${pkgs.stdenv.hostPlatform.system}.dsh;
        profiles.dsh-tui = {
            plugins = [
                "@deepseek-ai/dsh-base"
                "@deepseek-harness-tui/dsh-tui@0.21.3"
            ];
            specsHash = "sha256-R7jll3akN4plqLB0cG90jPFRINLp9N+F9baPmStFjcQ=";
            userPatchesFile = builtins.path {
                path = ./cordis.patch.yml;
                name = "cordis.patch.yml";
            };
        };
    };
}
