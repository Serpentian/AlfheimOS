{ config, pkgs, ... }:
let
    tarantoolAnnotations = pkgs.fetchFromGitHub {
        owner = "tarantool";
        repo = "tarantool-vscode";
        rev = "137696b385a53b2206380519c944c8aa42e7db79";
        hash = "sha256-DLYh/9EBKYH4jdgIe/jbjsTAjHsx9YGjnliURcyt8A4=";
    };

    # Select one Lua server per buffer, with Tarantool APIs scoped to tnt projects.
    luaRoot = server: tarantool: {
        __raw = ''
            function(bufnr, on_dir)
                local filename = vim.api.nvim_buf_get_name(bufnr)
                local is_tarantool = vim.startswith(filename,
                    ${builtins.toJSON "${config.home.homeDirectory}/Programming/tnt/"})
                if is_tarantool ~= ${builtins.toJSON tarantool} then
                    return
                end
                on_dir(vim.fs.root(bufnr, vim.lsp.config.${server}.root_markers)
                    or vim.fs.dirname(filename))
            end
        '';
    };
in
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
            extraOptions.root_dir = luaRoot "lua_ls" false;
            settings = {
                runtime.version = "LuaJIT";
                workspace.checkThirdParty = false;
            };
        };
        servers.emmylua_ls = {
            enable = true;
            extraOptions.root_dir = luaRoot "emmylua_ls" true;
            settings.emmylua = {
                diagnostics.enable = false;
                runtime.version = "LuaJIT";
                workspace.library = [
                    "${tarantoolAnnotations}/tarantool-annotations/Library"
                ];
            };
        };
    };
}
