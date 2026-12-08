#!/usr/bin/env bash
set -xeuo pipefail

gamescopeArgs=(
    --adaptive-sync # VRR support
    --hdr-enabled
    --mangoapp # performance overlay
    --rt
    --steam
)
steamArgs=(
    -pipewire-dmabuf
    -tenfoot
)

# Load overlay presets from MangoHud.conf.
export MANGOHUD=1
exec gamescope "${gamescopeArgs[@]}" -- steam "${steamArgs[@]}"
