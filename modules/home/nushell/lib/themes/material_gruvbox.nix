{ lib, ... }:
let
  bg0 = "#1d2021";
  bg1 = "#282828";
  bg2 = "#282828";
  bg3 = "#3c3836";
  bg4 = "#3c3836";
  bg5 = "#504945";
  bg_statusline1 = "#282828";
  bg_statusline2 = "#32302f";
  bg_statusline3 = "#504945";
  bg_diff_green = "#32361a";
  bg_visual_green = "#333e34";
  bg_diff_red = "#3c1f1e";
  bg_visual_red = "#442e2d";
  bg_diff_blue = "#0d3138";
  bg_visual_blue = "#2e3b3b";
  bg_visual_yellow = "#473c29";
  bg_current_word = "#32302f";

  fg0 = "#d4be98";
  fg1 = "#ddc7a1";
  gruv_red = "#ea6962";
  gruv_orange = "#e78a4e";
  gruv_yellow = "#d8a657";
  gruv_green = "#a9b665";
  gruv_aqua = "#89b482";
  gruv_blue = "#7daea3";
  gruv_purple = "#d3869b";
  bg_red = "#ea6962";
  bg_green = "#a9b665";
  bg_yellow = "#d8a657";

  grey0 = "#7c6f64";
  grey1 = "#928374";
  grey2 = "#a89984";
in
{
  programs.nushell.settings.color_config = {
    # Table
    separator = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';
    header = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_green}" attr: b }'';
    row_index = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_green}" attr: b }'';

    # Command Line Input
    hints = lib.hm.nushell.mkNushellInline ''{ fg: "${grey0}" }'';
    search_result = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" bg: "${gruv_red}" }'';
    leading_trailing_space_bg = lib.hm.nushell.mkNushellInline "{ attr: n }";

    # Printing - Datatypes
    int = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_purple}" }'';
    float = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_purple}" }'';
    string = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_purple}" }'';
    bool = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_purple}" }'';
    date = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_orange}" }'';
    duration = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_orange}" }'';
    filesize = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_aqua}" }'';
    range = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';
    glob = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_purple}" }'';
    cell-path = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';
    binary = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';
    empty = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_aqua}" }'';

    # Command Line - Datatypes
    shape_int = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_purple}" }'';
    shape_float = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_purple}" }'';
    shape_string = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_yellow}" }'';
    shape_string_interpolation = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';
    shape_raw_string = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_yellow}" }'';
    shape_bool = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_aqua}" }'';
    shape_datetime = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_aqua}" }'';
    shape_range = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_purple}" }'';
    shape_closure = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_red}" }'';
    shape_binary = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_purple}" }'';
    shape_nothing = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';
    shape_custom = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';

    shape_list = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';
    shape_record = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';
    shape_table = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';
    shape_block = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';

    # Command Line - Declarations
    shape_variable = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';
    shape_vardecl = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_blue}" }'';
    shape_garbage = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" bg: "${gruv_red}" attr: b }'';
    shape_signature = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_red}" }'';

    # Command Line - Operators
    shape_operator = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_orange}" }'';
    shape_or = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_orange}" }'';
    shape_and = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_orange}" }'';
    shape_match_pattern = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_purple}" }'';
    shape_matching_brackets = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_yellow}" attr: b }'';
    shape_flag = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_yellow}" }'';
    shape_pipe = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';
    shape_redirection = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';
    shape_globpattern = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_yellow}" }'';
    shape_internalcall = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_red}" }'';

    # Command Line - External
    shape_external = lib.hm.nushell.mkNushellInline ''{ fg: "${fg0}" }'';
    shape_external_resolved = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_red}" attr: b }'';
    shape_externalarg = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_yellow}" }'';

    # Command Line - Filesystem
    shape_directory = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_yellow}" }'';
    shape_filepath = lib.hm.nushell.mkNushellInline ''{ fg: "${gruv_yellow}" }'';
  };
}
