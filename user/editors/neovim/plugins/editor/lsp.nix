{ pkgs, ... }:
{
    programs.nixvim.plugins.lsp = {
        enable = true;
        keymaps = {
            silent = true;
            lspBuf = {
                "gD" = "declaration";
                "gd" = "definition";
            };
        };
        servers.clangd = {
            enable = true;
            cmd = [
                "${pkgs.clang-tools}/bin/clangd"
                "--background-index"
                # Discover headers from each project's Nix GCC toolchain.
                "--query-driver=/nix/store/*-gcc-wrapper-*/bin/*"
            ];
        };
        servers.lua_ls = {
            enable = true;
            settings = {
                # Tarantool and Neovim both use LuaJIT.
                runtime.version = "LuaJIT";
                workspace.checkThirdParty = false;
            };
        };
    };
}
