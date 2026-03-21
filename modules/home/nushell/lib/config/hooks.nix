{ lib, ... }:
{
  programs.nushell.settings.hooks = {
    pre_prompt = lib.hm.nushell.mkNushellInline "[{ null }]";
    pre_execution = lib.hm.nushell.mkNushellInline "[{ null }]";
    env_change = lib.hm.nushell.mkNushellInline "{PWD: [{|before, after| null }]}";
    display_output = "if (term size).columns >= 100 { table -e } else { table }";
    command_not_found = lib.hm.nushell.mkNushellInline "{ null }";
  };
}
