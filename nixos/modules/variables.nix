{...}:
{
    environment.sessionVariables = {  
        #NIX_CONF = "/etc/nixos/nix.conf";
    };

    environment.etc."nixos-config".source = self;
}
