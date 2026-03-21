{ username, ... }:
{
  programs.yazi.theme = {
    mgr = {
      cwd = {
        fg = "#d8a657";
      }; # yellow
      hovered = {
        reversed = true;
      };
      preview_hovered = {
        underline = true;
      };
      find_keyword = {
        fg = "#1d2021";
        bold = true;
        italic = true;
        underline = true;
      }; # dark gray
      find_position = {
        fg = "#d3869b";
        bg = "reset";
        bold = true;
        italic = true;
      }; # purple

      marker_copied = {
        fg = "#d8a657";
        bg = "#d8a657";
      }; # yellow
      marker_cut = {
        fg = "#ea6962";
        bg = "#ea6962";
      }; # red
      marker_marked = {
        fg = "#d3869b";
        bg = "#d3869b";
      }; # purple
      marker_selected = {
        fg = "#ddc7a1";
        bg = "#ddc7a1";
      }; # ivory

      tab_active = {
        reversed = true;
      };
      tab_inactive = { };
      tab_width = 1;

      count_copied = {
        fg = "#1d2021";
        bg = "#d8a657";
      }; # yellow
      count_cut = {
        fg = "#1d2021";
        bg = "#ea6962";
      }; # red
      count_selected = {
        fg = "#1d2021";
        bg = "#ddc7a1";
      }; # ivory

      border_symbol = "│";
      border_style = {
        fg = "#3c3836";
      }; # light gray

      syntect_theme = "/home/${username}/.config/yazi/tmtheme.xml";
    };

    tabs = {
      active = {
        fg = "#3c3836";
        bg = "#ddc7a1";
        bold = true;
      }; # ivory
      inactive = {
        fg = "#ddc7a1";
        bg = "#3c3836";
      }; # light gray
    };

    mode = {
      normal_main = {
        fg = "#1d2021";
        bg = "#ddc7a1";
        bold = true;
      }; # ivory
      normal_alt = {
        fg = "#ddc7a1";
        bg = "#3c3836";
      };

      select_main = {
        fg = "#1d2021";
        bg = "#d3869b";
        bold = true;
      }; # purple
      select_alt = {
        fg = "#d3869b";
        bg = "#3c3836";
      };

      unset_main = {
        fg = "#1d2021";
        bg = "#e78a4e";
        bold = true;
      }; # orange
      unset_alt = {
        fg = "#e78a4e";
        bg = "#3c3836";
      };
    };

    status = {
      perm_sep = {
        fg = "#3c3836";
      }; # ivory
      perm_type = {
        fg = "#ddc7a1";
      }; # ivory
      perm_read = {
        fg = "#1d2021";
      }; # dark gray
      perm_write = {
        fg = "#ea6962";
      }; # red
      perm_exec = {
        fg = "#a9b665";
      }; # green

      progress_label = {
        fg = "#ffffff";
        bold = true;
      }; # black
      progress_normal = {
        fg = "#a9b665";
        bg = "#3c3836";
      }; # green
      progress_error = {
        fg = "#ea6962";
        bg = "#3c3836";
      }; # red
    };

    pick = {
      border = {
        fg = "#3c3836";
      }; # ivory
      active = {
        fg = "#d3869b";
        bold = true;
      }; # purple
      inactive = { };
    };

    input = {
      border = {
        fg = "#3c3836";
      }; # ivory
      title = { };
      value = { };
      selected = {
        reversed = true;
      };
    };

    cmp = {
      border = {
        fg = "#3c3836";
      }; # ivory
    };

    tasks = {
      border = {
        fg = "#3c3836";
      }; # ivory
      title = { };
      hovered = {
        fg = "#d3869b";
        underline = true;
      }; # purple
    };

    which = {
      mask = {
        bg = "#3c3836";
      }; # light gray
      cand = {
        fg = "#7daea3";
      }; # blue
      rest = {
        fg = "#282828";
      }; # gray
      desc = {
        fg = "#d8a657";
      }; # yellow
      separator = "  ";
      separator_style = {
        fg = "#ddc7a1";
      }; # ivory
    };

    help = {
      on = {
        fg = "#d8a657";
      }; # yellow
      run = {
        fg = "#89b482";
      }; # aqua
      hovered = {
        reversed = true;
        bold = true;
      };
      footer = {
        fg = "#3c3836";
        bg = "#ddc7a1";
      }; # ivory
    };

    notify = {
      title_info = {
        fg = "#7daea3";
      }; # blue
      title_warn = {
        fg = "#e78a4e";
      }; # orange
      title_error = {
        fg = "#ea6962";
      }; # red
    };

    filetype = {
      rules = [
        {
          mime = "image/*";
          fg = "#7daea3";
        } # blue
        {
          mime = "{audio,video}/*";
          fg = "#d8a657";
        } # yellow
        {
          mime = "application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}";
          fg = "#d3869b";
        } # purple
        {
          mime = "application/{pdf,doc,rtf}";
          fg = "#a9b665";
        } # green
        {
          name = "*";
          fg = "#ddc7a1";
        } # fg1
        {
          name = "*/";
          fg = "#89b482";
        } # aqua
      ];
    };
  };
}
