{ config, lib, pkgs, ... }:
let
    modelDir = "${config.home.homeDirectory}/Drives/ssd2/models";
    modelFile = "${modelDir}/Muse-Glimmer-1.5-30B-Ora-3.1bpw.gguf";
    draftModel = "${modelDir}/dflash-Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf";
    modelAlias = "muse-glimmer-1.5-30b-ora-3.1bpw";
    port = 8082;

    llamaServer = "${pkgs.llama-cpp-rocm}/bin/llama-server";
in
{
    home.packages = [
        pkgs.llama-cpp-rocm
    ];

    systemd.user.services.llama-cpp = {
        Unit = {
            Description = "llama.cpp server for Muse-Glimmer-1.5-30B Ora 3.1bpw";
            StartLimitIntervalSec = 0;
        };
        Service = {
            Type = "simple";
            ExecStart = lib.escapeShellArgs [
                llamaServer
                "--model" modelFile
                "--alias" modelAlias
                "--host" "127.0.0.1"
                "--port" (toString port)
                "--parallel" "1"
                "--kv-unified"
                "--n-gpu-layers" "999"
                "--flash-attn" "on"
                "--ctx-size" "131072"
                "--batch-size" "1024"
                "--ubatch-size" "256"
                "--cache-type-k" "q8_0"
                "--cache-type-v" "q8_0"
                "--spec-type" "draft-dflash"
                "--spec-draft-model" draftModel
                "--spec-draft-n-max" "4"
                "--spec-draft-ngl" "999"
                "--jinja"
                "--reasoning-format" "deepseek"
                "--temp" "1.0"
                "--top-p" "0.95"
                "--top-k" "64"
            ];
            Restart = "on-failure";
            RestartSec = 5;
            TimeoutStopSec = 30;
            Environment = [
                "HSA_OVERRIDE_GFX_VERSION=11.0.1"
                "HCC_AMDGPU_TARGET=gfx1101"
            ];
        };
        Install.WantedBy = [ "default.target" ];
    };

    programs.opencode.settings.providers.local = {
        name = "Local llama.cpp";
        package = "@opencode/ai/providers/openai-compatible";
        settings = {
            baseURL = "http://127.0.0.1:${toString port}/v1";
            apiKey = "local";
            timeout = false;
        };
        models.muse-glimmer-30b = {
            name = "Muse-Glimmer 1.5 30B (Ora 3.1bpw)";
            modelID = modelAlias;
            capabilities = {
                tools = true;
                reasoning = {
                    supported = true;
                    effort = [ "low" "medium" "high" "xhigh" ];
                };
            };
            limit = {
                context = 131072;
                output = 32768;
            };
        };
    };
}
