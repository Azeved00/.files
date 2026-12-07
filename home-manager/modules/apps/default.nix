{pkgs, inputs, ...}:
{
    imports =  [
        ./alacritty.nix
        ./feh.nix
        ./firefox.nix
        ./zathura.nix
        ./drawio.nix
        ./librewolf
    ];

    home.packages = with pkgs; [ 
        pinta
        vlc
        obsidian
        libnotify
    ];
}
