{config, lib, pkgs, inputs, ...}: with lib;
let
    cfg = config.dotfiles.home-manager.librewolf;
in
{

    options.dotfiles.home-manager.librewolf = {
        enable = mkEnableOption "Enable Librewolf home-manager module";
        profile = mkOption {
            description = "Profile to activate librewolf";
            type = types.str;
            default = "default";
        };
    };

    config = mkIf cfg.enable {
        home.sessionVariables.BROWSER = "librewolf";
        
        programs.librewolf = {
            enable = true;
            profiles."${cfg.profile}" = {
                settings = {
                    "browser.aboutConfig.showWarning" = false;
                    "browser.tabs.warnOnClose" = false;
                    "widget.use-xdg-desktop-portal" = true;
                    "browser.bookmarks.showMobileBookmarks" = false;

                    "browser.theme.content-theme" = 0;
                    "browser.theme.toolbar-theme" = 0;
                };
                search = {
                    force = true;
                    default = "Brave Search";
                    privateDefault = "Brave Search";
                    engines = {
                        "Nix Packages" = {
                            urls = [{
                                template = "https://search.nixos.org/packages";
                                params = [
                                    { name = "type"; value = "packages"; }
                                    { name = "query"; value = "{searchTerms}"; }
                                ];
                            }];

                            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
                            definedAliases = [ "@nixpkgs" ];
                        };

                        "NixOS Wiki" = {
                            urls = [{ template = "https://nixos.wiki/index.php?search={searchTerms}"; }];
                            iconUpdateURL = "https://nixos.wiki/favicon.png";
                            updateInterval = 24 * 60 * 60 * 1000; # every day
                            definedAliases = [ "@nixwiki" ];
                        };

                        "Brave Search" = {
                            urls = [{
                                template = "https://search.brave.com/search";
                                params = [
                                    { name = "q"; value = "{searchTerms}"; }
                                ];
                            }];
                            definedAliases = [ "@brave" ];
                        };

                        "Home-Manager Option Search" = {
                            urls = [{
                                template = "https://home-manager-options.extranix.com/?";
                                params = [
                                    { name = "query"; value = "{searchTerms}"; }
                                ];
                            }];
                            definedAliases = [ "@hmoptions" ];
                        };
                    };
                };

                #extensions.packages = with inputs.nur.repos.rycee.firefox-addons; [
                #bitwarden
                #sideberry
                #unhook
                #vimium
                #];

                userChrome = ''
                    #TabsToolbar { display: none !important; }
                    #sidebar-panel-header { display: none !important; }
                    #sidebar-main { display: none !important; }
                    #sidebar-box { padding-inline-start: 0px !important; }
                    * { border-radius: 0px !important; }

                /* Sidebery: collapsed to icons, expands on hover */
#sidebar-box[sidebarcommand="_3c078156-979c-498b-8990-85f7987dd929_-sidebar-action"] {
  position: relative !important;
  z-index: 100 !important;
  min-width: 48px !important;
  max-width: 48px !important;
  overflow: hidden !important;
  transition: all 0.2s ease;
}
#sidebar-box[sidebarcommand="_3c078156-979c-498b-8990-85f7987dd929_-sidebar-action"]:hover {
  min-width: 260px !important;
  max-width: 260px !important;
  margin-right: -212px !important;
}
#sidebar-box[sidebarcommand="_3c078156-979c-498b-8990-85f7987dd929_-sidebar-action"] #sidebar-header,
#sidebar-box[sidebarcommand="_3c078156-979c-498b-8990-85f7987dd929_-sidebar-action"] + #sidebar-splitter {
  display: none !important;
}
#sidebar-box[sidebarcommand="_3c078156-979c-498b-8990-85f7987dd929_-sidebar-action"] #sidebar {
  min-width: 0 !important;
  width: 100% !important;
}                '';
            };
        };
    };
}
