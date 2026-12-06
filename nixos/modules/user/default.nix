{...}:
{
    users.mutableUsers = true;

    users.users.azevedo = {
        description = "Azevedo";
        home = "/home/azevedo";
        isNormalUser = true;
        initialPassword = "pw123";
        extraGroups = [  
            "networkmanager" "wheel" "audio" 
            "dialout" "cdrom" "gamemode" "docker"
        ];

        openssh.authorizedKeys.keyFiles = [
            ./glaceon.pub
            ./blizzard.pub
            ./aurora.pub
        ];
    };
}
