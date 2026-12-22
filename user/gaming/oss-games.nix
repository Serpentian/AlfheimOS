{pkgs, ...}:
{
    home.packages = with pkgs; [
        _supertuxkart
        # zeroad
        wesnoth
        xonotic
        luanti
        airshipper
        pioneer
        vcmi
    ];
}
