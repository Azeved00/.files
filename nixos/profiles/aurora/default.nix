{...}:
{

    imports = [ ./hardware.nix ];
    
    networking.hostName = "aurora";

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

    programs.steam = {
        enable = true;
    };

}
