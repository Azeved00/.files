{
    description = "Configuration files shannanigans";

    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
        
        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        sops-nix = {
            url = "github:mic92/sops-nix";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        
        hyprland = {
            type = "git";
            url = "https://github.com/hyprwm/Hyprland";
            submodules = true;
        };

        zen-browser = {
            url = "github:0xc000022070/zen-browser-flake";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        curseforge = {
            url = "github:Eveeifyeve/Curseforge-nix";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        bright-bit.url ="github:Azeved00/bright-bit";
        dev-command.url ="github:Azeved00/dev-command";
        #bright-bit.url ="path:/home/azevedo/Development/config/bright-bit";
        #dev-command.url ="path:/home/azevedo/Dev/dev-command";
	};

    outputs = { self, nixpkgs, ... } @ inputs: 
    let
        myLib = import ./lib/default.nix {inherit inputs;};
        system = "x86_64-linux";
        pkgs = myLib.mkPkgs system;
    in
    with myLib; {
        nixosModule = import ./nixos/modules;
        homeManagerModule = import ./home-manager/modules;


        nixosConfigurations = {
            blizzard = mkSystem system ./nixos/profiles/blizzard {};
            #chilly = mkSystem system ./nixos/profiles/chilly {};
	        glaceon = mkSystem system ./nixos/profiles/glaceon {};		
	        aurora = mkSystem system ./nixos/profiles/aurora {};		
	        hail = mkSystem system ./nixos/profiles/hail {};		
        };

    	homeConfigurations = {
            blizzard = mkHome system ./home-manager/profiles/blizzard.nix;
            frost = mkHome system ./home-manager/profiles/frost.nix;
		    glaceon = mkHome system ./home-manager/profiles/glaceon.nix;
		    aurora = mkHome system ./home-manager/profiles/aurora.nix;
	        co6 = mkHome system ./home-manager/profiles/co6.nix;
        };

        templates.dev = {
            path = ./dev-template;
            description = "A general template for development through a nix shell";
        };


        devShells."${system}"= {
            default = pkgs.mkShell {
                name = "Dotfiles Development";
            };
            cdrip = pkgs.mkShell {
                name = "CD Ripping";
                buildInputs = [pkgs.abcde pkgs.libnotify];

                shellHook = ''
                    alias rip="abcde -B -o flac -d /dev/sr0 && notify-send \"CD Ripping Finished\" \"\"";
                    send(){
                        rsync -avz ./$1 root@192.168.1.197:/srv/media/music/
                    }
                '';
            };
        };
    };
}
