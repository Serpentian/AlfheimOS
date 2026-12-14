{ config, pkgs, ... }:

{
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot/efi";
  boot.loader.grub = {
    enable = true;
    device = "nodev";
    efiSupport = true;
    extraEntries = ''
      menuentry "Fedora Linux" {
        search --no-floppy --fs-uuid --set=root 10F5-B8A7
        chainloader /EFI/fedora/shimx64.efi
      }
    '';
  };
}
