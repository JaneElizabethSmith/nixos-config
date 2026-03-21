{ lib, ... }:
let
  create_left_prompt = lib.hm.nushell.mkNushellInline "def create_left_prompt [] { }";
  create_right_prompt = lib.hm.nushell.mkNushellInline "def create_left_prompt [] { }";
in
{
  programs.nushell.environmentVariables = {
    PROMPT_COMMAND = lib.hm.nushell.mkNushellInline "{|| }";
    PROMPT_COMMAND_RIGHT = lib.hm.nushell.mkNushellInline "{|| }";
    PROMPT_INDICATOR = lib.hm.nushell.mkNushellInline ''{|| "> " }'';
    PROMPT_INDICATOR_VI_INSERT = lib.hm.nushell.mkNushellInline ''{|| ": " }'';
    PROMPT_INDICATOR_VI_NORMAL = lib.hm.nushell.mkNushellInline ''{|| "> " }'';
    PROMPT_MULTILINE_INDICATOR = lib.hm.nushell.mkNushellInline ''{|| "::: " }'';
  };
}
