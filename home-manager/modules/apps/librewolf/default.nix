{config, lib, pkgs, inputs, ...}: with lib;
let
    cfg = config.dotfiles.home-manager.librewolf;
    buildMozillaXpiAddon = import ./build-addon.nix {
        inherit (pkgs) fetchurl stdenv lib;
    };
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

                extensions.packages = [
                    #bitwarden
                    (buildMozillaXpiAddon {
                        pname = "bitwarden";
                        version = "2026.11.0";
                        addonId = "{446900e4-71c2-419f-a6a7-df9c091e268b}";
                        url = "https://addons.mozilla.org/firefox/downloads/file/5278513/bitwarden_password_manager-2026.11.0.xpi";
                        sha256 = "607d6433d9de151a4c51135ad9e70882460d0e0493a9b585f15a9848d5f10b97";
                        meta = with lib;
                        {
                            homepage = "https://bitwarden.com";
                            description = "Securely store, share, and autofill passwords and passkeys anywhere.";
                            mozPermissions = [
                                "<all_urls>"
                                "*://*/*"
                                "alarms"
                                "clipboardRead"
                                "clipboardWrite"
                                "contextMenus"
                                "idle"
                                "storage"
                                "tabs"
                                "unlimitedStorage"
                                "webNavigation"
                                "webRequest"
                                "webRequestBlocking"
                                "notifications"
                                "file:///*"
                            ];
                            platforms = platforms.all;
                        };
                    })
                    #sideberry
                    (buildMozillaXpiAddon {
                        pname = "sidebery";
                        version = "5.7.0";
                        addonId = "{3c078156-979c-498b-8990-85f7987dd929}";
                        url = "https://addons.mozilla.org/firefox/downloads/file/5326602/sidebery-5.7.0.xpi";
                        sha256 = "a06f234d80eb7fde584b148ae084f8aea84f1655d46cbba34271c13f10f44fa5";
                        meta = with lib;
                        {
                            homepage = "https://github.com/mbnuqw/sidebery";
                            description = "Vertical tabs tree and bookmarks in sidebar with advanced containers configuration, grouping and many other features.";
                            license = licenses.mit;
                            mozPermissions = [
                                "activeTab"
                                "tabs"
                                "publicSuffix"
                                "contextualIdentities"
                                "cookies"
                                "storage"
                                "unlimitedStorage"
                                "sessions"
                                "menus"
                                "menus.overrideContext"
                                "search"
                                "theme"
                                "identity"
                            ];
                            platforms = platforms.all;
                        };
                    })
                    #unhook

                    #vimium
                    (buildMozillaXpiAddon {
                        pname = "vimium";
                        version = "2.4.2";
                        addonId = "{d7742d87-e61d-4b78-b8a1-b469842139fa}";
                        url = "https://addons.mozilla.org/firefox/downloads/file/4717567/vimium_ff-2.4.2.xpi";
                        sha256 = "131e2a67580e7ae9125ab19781159e61409fac47b441fc2782aab76396ead196";
                        meta = with lib;
                        {
                            homepage = "https://github.com/philc/vimium";
                            description = "The Hacker's Browser. Vimium provides keyboard shortcuts for navigation and control in the spirit of Vim.";
                            license = licenses.mit;
                            mozPermissions = [
                                "tabs"
                                "bookmarks"
                                "history"
                                "storage"
                                "sessions"
                                "notifications"
                                "scripting"
                                "webNavigation"
                                "search"
                                "clipboardRead"
                                "clipboardWrite"
                                "<all_urls>"
                                "file:///"
                                "file:///*/"
                            ];
                            platforms = platforms.all;
                        };
                    })
                    #zotero
                    (buildMozillaXpiAddon {
                        pname = "zotero-connector";
                        version = "5.0.218";
                        addonId = "zotero@chnm.gmu.edu";
                        url = "https://download.zotero.org/connector/firefox/release/Zotero_Connector-5.0.218.xpi";
                        sha256 = "2fa2c587af3a291e416ab9959e63c68b8f6c840d378220cc11dfb8c2e9954302";
                        mozPermissions = [
                            "http://127.0.0.1/*"
                            "https://repo.zotero.org/*"
                            "https://api.zotero.org/*"
                            "http://*/*"
                            "https://*/*"
                            "tabs"
                            "contextMenus"
                            "cookies"
                            "storage"
                            "scripting"
                            "webRequest"
                            "webRequestBlocking"
                            "webNavigation"
                            "declarativeNetRequest"
                            "management"
                            "clipboardWrite"
                        ];
                        meta = with lib; {
                            homepage = "https://www.zotero.org/";
                            description = "Save references to Zotero from your web browser";
                            license = licenses.agpl3Plus;
                            platforms = platforms.all;
                        };
                    })
                ];
            };
        };
    };
}
