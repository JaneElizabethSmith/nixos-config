{ lib, config, ... }:
{
  programs.nushell.environmentVariables = {
    ENV_CONVERSIONS.PATH = {
      from_string = lib.hm.nushell.mkNushellInline "{|s| $s | split row (char esep) }";
      to_string = lib.hm.nushell.mkNushellInline "{|v| $v | str join (char esep) }";
    };
    EDITOR = "hx";
    KUBECONFIG = "${config.home.homeDirectory}/.kube/config";
  };
}
