{ bs-manager, procps, ... }:

bs-manager.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [ ./bs-manager-linux.patch ];

    postPatch = (old.postPatch or "") + ''
        # NixOS has no /bin/ps; process tracking must use the packaged executable.
        substituteInPlace src/main/helpers/os.helpers.ts \
            --replace-fail /bin/ps ${procps}/bin/ps

        substituteInPlace src/main/services/steam.service.ts \
            --replace-fail @pgrep@ ${procps}/bin/pgrep
    '';
})
