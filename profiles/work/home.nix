{ config, pkgs, settings, inputs, ...}:
{
    imports = [
        ../../themes/lib/common.nix
        ../../themes/lib/home.nix
        ../../user/apps/spotify.nix
        ../../user/apps/kitty.nix
        ../../user/apps/git.nix
        ../../user/apps/btop
        ../../user/apps/superfile.nix
        ../../user/apps/zathura.nix
        ../../user/apps/cava.nix
        ../../user/apps/khal.nix
        ../../user/apps/ssh.nix
        ../../user/llms
        # ../../user/apps/neofetch
        ../../user/gaming/nethack.nix
        ../../user/shells/${settings.shell}.nix
        ../../user/virtualization
    ] ++ (map (wm: ../../user/wm/${wm}) settings.wms)
      ++ (map (editor: ../../user/editors/${editor}) settings.editors)
      ++ (map (browser: ../../user/browsers/${browser}.nix) settings.browsers);

    home = {
        username = settings.username;
        homeDirectory = "/home/${settings.username}";
    };

    # Add packages from the pkgs dir
    nixpkgs.overlays =
        (import ../../pkgs/lib/overlays.nix )
        ++ [ inputs.nur.overlays.default ];
    nixpkgs.config.allowUnfree = true; # Sorry, Stallman(

    home.packages = with pkgs; [
        libreoffice
        yubikey-manager
        obs-studio
        tty-clock
        # teleport
        rtorrent
        swayimg
        openvpn
        update-resolv-conf
        drawio
        gimp
        mpv

        element-desktop
        ostui

        # Sometimes needed for work.
        chromium

        # These packages are compulsury.
        # settings.editorPkg
        # settings.browserPkg
        # settings.termPkg
    ];

    xdg.enable = true;
    xdg.userDirs = {
        enable = true;
        createDirectories = true;
        setSessionVariables = true;
        music = "${config.home.homeDirectory}/Media/Music";
        videos = "${config.home.homeDirectory}/Media/Videos";
        pictures = "${config.home.homeDirectory}/Media/Pictures";
        download = "${config.home.homeDirectory}/Downloads";
        documents = "${config.home.homeDirectory}/Documents";
        templates = null;
        desktop = null;
        publicShare = null;
        extraConfig = {
            DOTFILES = "${settings.dotfilesDir}";
            BOOK = "${config.home.homeDirectory}/Media/Books";
        };
    };

    home.sessionVariables = {
        EDITOR = settings.preferredEditor;
        BROWSER = settings.preferredBrowser;
    };

    programs.home-manager.enable = true;
    home.stateVersion = "23.05";
}
