{ homeDirectory, config, pkgs, ... }:

let
  xdg_configHome = "${homeDirectory}/.config";
  xdg_dataHome = "${homeDirectory}/.local/share";
  xdg_stateHome = "${homeDirectory}/.local/state";
in
{
  # "${xdg_configHome}/sketchybar" = {
  #   source = ./config/sketchybar;
  #   recursive = true;
  #   executable = true;
  # };

  # /etc/zshenv from nix-darwin resets PATH, and only interactive shells read .zshrc.
  "${homeDirectory}/.zshenv" = {
    text = ''
      [[ ":$PATH:" == *":$HOME/.local/bin:"* ]] || export PATH="$HOME/.local/bin:$HOME/.bun/bin:$PATH"
    '';
  };
}
