{ config, pkgs, ... }:

{
  home.file.".config/MangoHud/MangoHud.conf".text = ''
# Steam Deck levels: FPS only, horizontal, extended, detailed, off.
# Start with FPS only; Right Shift + F10 cycles through the levels.
preset=1,2,3,4,0
toggle_preset=Shift_R+F10
font_size=30
background_alpha=0.0
  '';
}
