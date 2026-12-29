{ config, lib, pkgs, ... }:
let
    modelDir = "${config.home.homeDirectory}/Drives/ssd2/models";
    oraModel = "${modelDir}/Muse-Glimmer-1.5-30B-Ora-3.1bpw.gguf";
    uncensoredModel = "${modelDir}/Muse-Glimmer-1.5-30B-Uncensored-RCO-10650M-IQ3_S_RCO.gguf";
    draftModel = "${modelDir}/dflash-Muse-Glimmer-1.5-30B-INT4-Q4_K.gguf";
    port = 8082;

    llamaServer = "${pkgs.llama-cpp-rocm}/bin/llama-server";

    modelsPreset = pkgs.writeText "llama-cpp-models.ini" ''
        version = 1

        [*]
        n-gpu-layers = 999
        flash-attn = on
        ctx-size = 131072
        parallel = 1
        kv-unified = true
        batch-size = 1024
        ubatch-size = 256
        cache-type-k = q8_0
        cache-type-v = q8_0
        spec-type = draft-dflash
        spec-draft-n-max = 4
        spec-draft-ngl = 999
        jinja = true
        reasoning-format = deepseek
        temp = 1.0
        top-p = 0.95
        top-k = 64
        stop-timeout = 30

        [muse-glimmer-30b]
        model = ${oraModel}
        model-draft = ${draftModel}

        [muse-glimmer-uncensored]
        model = ${uncensoredModel}
        model-draft = ${draftModel}
    '';

    opencodeModel = name: modelID: {
        inherit name modelID;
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
in
{
    home.packages = [
        pkgs.llama-cpp-rocm
    ];

    systemd.user.services.llama-cpp = {
        Unit = {
            Description = "llama.cpp router for Muse-Glimmer 1.5 30B models";
            StartLimitIntervalSec = 0;
        };
        Service = {
            Type = "simple";
            ExecStart = lib.escapeShellArgs [
                llamaServer
                "--host" "127.0.0.1"
                "--port" (toString port)
                "--models-preset" modelsPreset
                "--models-max" "1"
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
        models.muse-glimmer-30b = opencodeModel
            "Muse-Glimmer 1.5 30B (Ora 3.1bpw)"
            "muse-glimmer-30b";
        models.muse-glimmer-uncensored = opencodeModel
            "Muse-Glimmer 1.5 30B Uncensored (IQ3_S_RCO)"
            "muse-glimmer-uncensored";
    };
}
