{ pkgs, ... }:
{
  home.packages = with pkgs; [
    helix
  ];

  programs.helix = {
    enable = true;
    defaultEditor = true;
  };

  programs.helix.settings = {
    theme = "material_gruvbox";

    editor = {
      scrolloff = 5;
      mouse = true;
      middle-click-paste = true;
      scroll-lines = 3;
      shell = [
        "nu"
        "-c"
      ];
      line-number = "absolute";
      cursorline = false;
      cursorcolumn = false;
      auto-completion = true;
      auto-format = true;
      idle-timeout = 250;
      completion-timeout = 250;
      preview-completion-insert = true;
      completion-trigger-len = 2;
      completion-replace = false;
      auto-info = true;
      true-color = false;
      undercurl = false;
      rulers = [ ];
      bufferline = "always";
      color-modes = true;
      text-width = 80;
      workspace-lsp-roots = [ ];
      default-line-ending = "native";
      insert-final-newline = true;
      popup-border = "none";
      indent-heuristic = "hybrid";
      jump-label-alphabet = "abcdefghijklmnopqrstuvwxyz";

      statusline = {
        left = [
          "mode"
          "file-name"
          "read-only-indicator"
          "file-modification-indicator"
        ];
        center = [
          "version-control"
          "spacer"
          "diagnostics"
          "spinner"
        ];
        right = [
          "selections"
          "register"
          "position"
        ];
        separator = "│";

        mode = {
          normal = "NOR";
          insert = "INS";
          select = "SEL";
        };
      };

      lsp = {
        enable = true;
        display-messages = false;
        auto-signature-help = true;
        display-inlay-hints = false;
        display-signature-help-docs = true;
        snippets = true;
        goto-reference-include-declaration = true;
      };

      cursor-shape = {
        normal = "block";
        insert = "block";
        select = "block";
      };

      file-picker = {
        hidden = true;
        follow-symlinks = true;
        deduplicate-links = true;
        parents = true;
        ignore = true;
        git-ignore = true;
        git-global = true;
        git-exclude = true;
        max-depth = 100;
      };

      auto-pairs = {
        "(" = ")";
        "{" = "}";
        "[" = "]";
        "\"" = "\"";
        "`" = "`";
        "<" = ">";
      };

      auto-save = {
        focus-lost = false;
        after-delay = {
          enable = false;
          timeout = 3000;
        };
      };

      search = {
        smart-case = true;
        wrap-around = true;
      };

      whitespace = {
        render = "none";
        characters = {
          space = "·";
          nbsp = "⍽";
          nnbsp = "␣";
          tab = "→";
          newline = "⏎";
          tabpad = "·";
        };
      };

      indent-guides = {
        render = false;
        character = "|";
        skip-levels = 0;
      };

      gutters = {
        layout = [
          "diagnostics"
          "spacer"
          "line-numbers"
          "spacer"
          "diff"
        ];
        line-numbers = {
          min-width = 3;
        };
      };

      soft-wrap = {
        enable = false;
        max-wrap = 20;
        max-indent-retain = 40;
        wrap-indicator = "↪";
        wrap-at-text-width = false;
      };

      smart-tab = {
        enable = true;
        supersede-menu = false;
      };
    };

    keys = {
      normal = {
        "C-j" = [
          "extend_to_line_bounds"
          "delete_selection"
          "paste_after"
        ];
        "C-k" = [
          "extend_to_line_bounds"
          "delete_selection"
          "move_line_up"
          "paste_before"
        ];
      };

      select = {
        "C-j" = [
          "extend_to_line_bounds"
          "delete_selection"
          "paste_after"
        ];
        "C-k" = [
          "extend_to_line_bounds"
          "delete_selection"
          "move_line_up"
          "paste_before"
        ];
      };
    };
  };

  programs.helix.languages = {
    language = [
      {
        name = "c";
        indent = {
          tab-width = 4;
          unit = "    ";
        };
      }
      {
        name = "cpp";
        indent = {
          tab-width = 4;
          unit = "    ";
        };
      }
      {
        name = "javascript";
        indent = {
          tab-width = 4;
          unit = "    ";
        };
      }
      {
        name = "kcl";
        scope = "source.k";

        file-types = [
          "kcl"
          { glob = "*.k"; }
        ];

        roots = [
          "kcl.mod"
          "kcl.yaml"
        ];

        language-servers = [
          "kcl-lsp"
        ];
      }
      {
        name = "toml";

        file-types = [
          "toml"
          { glob = "*.toml"; }
          { glob = "*.mod"; }
        ];
      }
    ];

    language-server = {
      kcl-lsp = {
        command = "kcl-language-server";
      };
    };
  };

  programs.helix.themes = {
    material_gruvbox =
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
        red = "#ea6962";
        orange = "#e78a4e";
        yellow = "#d8a657";
        green = "#a9b665";
        aqua = "#89b482";
        blue = "#7daea3";
        purple = "#d3869b";

        grey0 = "#7c6f64";
        grey1 = "#928374";
        grey2 = "#a89984";
      in
      {
        "type" = yellow;
        "constant" = purple;
        "constant.numeric" = purple;
        "constant.character.escape" = orange;
        "string" = green;
        "string.regexp" = blue;
        "comment" = grey0;
        "variable" = fg0;
        "variable.builtin" = blue;
        "variable.parameter" = fg0;
        "variable.other.member" = fg0;
        "label" = aqua;
        "punctuation" = grey2;
        "punctuation.delimiter" = grey2;
        "punctuation.bracket" = fg0;
        "keyword" = red;
        "keyword.directive" = aqua;
        "operator" = orange;
        "function" = green;
        "function.builtin" = blue;
        "function.macro" = aqua;
        "tag" = yellow;
        "namespace" = aqua;
        "attribute" = aqua;
        "constructor" = yellow;
        "module" = blue;
        "special" = orange;

        "markup.heading.marker" = grey2;
        "markup.heading.1" = {
          fg = red;
          modifiers = [ "bold" ];
        };
        "markup.heading.2" = {
          fg = orange;
          modifiers = [ "bold" ];
        };
        "markup.heading.3" = {
          fg = yellow;
          modifiers = [ "bold" ];
        };
        "markup.heading.4" = {
          fg = green;
          modifiers = [ "bold" ];
        };
        "markup.heading.5" = {
          fg = blue;
          modifiers = [ "bold" ];
        };
        "markup.heading.6" = {
          fg = fg0;
          modifiers = [ "bold" ];
        };
        "markup.list" = red;
        "markup.bold" = {
          modifiers = [ "bold" ];
        };
        "markup.italic" = {
          modifiers = [ "italic" ];
        };
        "markup.link.url" = {
          fg = blue;
          modifiers = [ "underlined" ];
        };
        "markup.link.text" = purple;
        "markup.quote" = grey2;
        "markup.raw" = green;

        "diff.plus" = green;
        "diff.delta" = orange;
        "diff.minus" = red;

        "ui.background" = {
          bg = bg0;
        };
        "ui.background.separator" = grey0;
        "ui.cursor" = {
          fg = bg0;
          bg = fg0;
        };
        "ui.cursor.match" = {
          fg = orange;
          bg = bg_visual_yellow;
        };
        "ui.cursor.insert" = {
          fg = bg0;
          bg = grey2;
        };
        "ui.cursor.select" = {
          fg = bg0;
          bg = blue;
        };
        "ui.cursorline.primary" = {
          bg = bg1;
        };
        "ui.cursorline.secondary" = {
          bg = bg1;
        };
        "ui.selection" = {
          bg = bg3;
        };
        "ui.linenr" = grey0;
        "ui.linenr.selected" = fg0;
        "ui.statusline" = {
          fg = fg0;
          bg = bg3;
        };
        "ui.statusline.inactive" = {
          fg = grey0;
          bg = bg1;
        };
        "ui.statusline.normal" = {
          fg = bg0;
          bg = fg0;
          modifiers = [ "bold" ];
        };
        "ui.statusline.insert" = {
          fg = bg0;
          bg = yellow;
          modifiers = [ "bold" ];
        };
        "ui.statusline.select" = {
          fg = bg0;
          bg = blue;
          modifiers = [ "bold" ];
        };
        "ui.bufferline" = {
          fg = grey0;
          bg = bg1;
        };
        "ui.bufferline.active" = {
          fg = fg0;
          bg = bg3;
          modifiers = [ "bold" ];
        };
        "ui.popup" = {
          fg = grey2;
          bg = bg2;
        };
        "ui.window" = {
          fg = grey0;
          bg = bg0;
        };
        "ui.help" = {
          fg = fg0;
          bg = bg2;
        };
        "ui.text" = fg0;
        "ui.text.focus" = fg0;
        "ui.menu" = {
          fg = fg0;
          bg = bg3;
        };
        "ui.menu.selected" = {
          fg = bg0;
          bg = blue;
          modifiers = [ "bold" ];
        };
        "ui.virtual.whitespace" = {
          fg = bg4;
        };
        "ui.virtual.indent-guide" = {
          fg = bg4;
        };
        "ui.virtual.ruler" = {
          bg = bg3;
        };

        "hint" = blue;
        "info" = aqua;
        "warning" = yellow;
        "error" = red;
        "diagnostic" = {
          underline = {
            style = "curl";
          };
        };
        "diagnostic.hint" = {
          underline = {
            color = blue;
            style = "dotted";
          };
        };
        "diagnostic.info" = {
          underline = {
            color = aqua;
            style = "dotted";
          };
        };
        "diagnostic.warning" = {
          underline = {
            color = yellow;
            style = "curl";
          };
        };
        "diagnostic.error" = {
          underline = {
            color = red;
            style = "curl";
          };
        };
      };
  };
}
