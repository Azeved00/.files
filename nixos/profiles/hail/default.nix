{ pkgs, modulesPath, lib, ... }: 
{
    imports = [
        "${modulesPath}/installer/cd-dvd/installation-cd-minimal.nix"
    ];
    boot.supportedFilesystems = lib.mkForce [ 
        "btrfs" "reiserfs" "vfat" 
        "f2fs" "xfs" "ntfs" "cifs" 
    ];

    networking.hostName = "hail";
    environment.etc."nixos-config".source = self;

    dotfiles.nixos.xserver.enable = true;
    dotfiles.nixos.xserver.layout = "us";
    dotfiles.nixos.tlp.enable = true;
    dotfiles.nixos.bluetooth.enable = true;

    services.xserver.xrandrHeads = [
        {
            output = "eDP-1";
            primary = true;
        }
    ];
}
