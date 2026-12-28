{ homeDirectory, stateVersion, user, config, pkgs, lib, ... }:

let
  sharedFiles = import ../shared/files.nix { inherit homeDirectory config pkgs; };
  additionalFiles = import ./files.nix { inherit homeDirectory config pkgs; };
in
{
  # imports = [
  # ];

  users.users.${user} = {
    name = "${user}";
    home = "/Users/${user}";
    isHidden = false;
    shell = pkgs.zsh;
  };

  homebrew = {
    enable = true;
    taps = [
      {
        name = "glasss13/alttab2";
        clone_target = "https://github.com/glasss13/alttab2.git";
        trusted = true;
      }
      {
        name = "glasss13/screenshot";
        clone_target = "https://github.com/glasss13/screenShot.git";
        trusted = true;
      }
    ];
    casks = pkgs.callPackage ./casks.nix { };
    brews = [
      "mysql"
      "node"
    ];
    onActivation.cleanup = "uninstall";
    onActivation.autoUpdate = true;
    onActivation.upgrade = true;

    # These app IDs are from using the mas CLI app
    # mas = mac app store
    # https://github.com/mas-cli/mas
    #
    # $ nix shell nixpkgs#mas
    # $ mas search <app name>
    #
    # If you have previously added these apps to your Mac App Store profile (but not installed them on this system),
    # you may receive an error message "Redownload Unavailable with This Apple ID".
    # This message is safe to ignore. (https://github.com/dustinlyons/nixos-config/issues/83)
    # masApps = {
    #   "1password" = 1333542190;
    #   "wireguard" = 1451685025;
    # };
  };

  # services.sketchybar = {
  #   enable = true;
  #   package = pkgs.sketchybar;
  #
  #   extraPackages = with pkgs; [
  #     coreutils
  #     curl
  #     gh
  #     gnugrep
  #     gnused
  #     jq
  #     lua5_4_compat
  #     wttrbar
  #     # pkgs.${namespace}.sketchyhelper
  #     # pkgs.${namespace}.dynamic-island-helper
  #   ];
  #
  # };

  # Enable home-manager
  home-manager = {
    useGlobalPkgs = true;
    users.${user} = { pkgs, config, lib, ... }: {
      home = {
        enableNixpkgsReleaseCheck = false;
        packages = pkgs.callPackage ./packages.nix { };
        file = lib.mkMerge [
          sharedFiles
          additionalFiles
        ];
        inherit stateVersion;
      };
      programs = { } // import ../shared/home-manager.nix { inherit user config pkgs lib; };

      # Marked broken Oct 20, 2022 check later to remove this
      # https://github.com/nix-community/home-manager/issues/3344
      manual.manpages.enable = false;
    };
  };

}
