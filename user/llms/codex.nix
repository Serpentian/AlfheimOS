{ inputs, pkgs, ... }: {
    home.packages = with pkgs; [
        # claude-code
        # inputs.codex.packages.${pkgs.stdenv.hostPlatform.system}.default
        codex
        bubblewrap
    ];
}
