{ pkgs, ... }:

let
  nu_plugin_nuplot = pkgs.callPackage ../../../../../pkgs/nu_plugin_nuplot/default.nix { };
in
{
  home.packages = [ nu_plugin_nuplot ];

  programs.nushell.plugins = [
    #nu_plugin_nuplot
  ];
}
