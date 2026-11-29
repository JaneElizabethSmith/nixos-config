{ pkgs, ... }:
{
  imports = [
    # Core
    ./env.nix
    ./alias.nix
    # Commands
    ./lib/commands/history.nix
    ./lib/commands/ls.nix
    ./lib/commands/rm.nix
    # Config
    ./lib/config/completions.nix
    ./lib/config/explore.nix
    ./lib/config/hooks.nix
    ./lib/config/shell.nix
    # Env
    ./lib/env/prompts.nix
    # Keybindings
    ./lib/keybindings/keybindings.nix
    # Menus
    ./lib/menus/completion.nix
    ./lib/menus/help.nix
    ./lib/menus/history.nix
    ./lib/menus/ide_completion.nix
    # Plugins
    ./lib/plugins/plugins.nix
    ./lib/plugins/garbage_collector.nix
    # Styling
    ./lib/styling/cursor.nix
    ./lib/styling/filesize.nix
    ./lib/styling/shell.nix
    ./lib/styling/table.nix
    # Themes
    ./lib/themes/material_gruvbox.nix
  ];

  home.packages = with pkgs; [
    nushell
  ];

  programs.nushell.enable = true;

  programs.nushell.loadSessionVariables = true;
}
