{ username, pkgs, ... }:
{
  imports = [
    ./keybindings/locked.nix
    ./keybindings/pane.nix
    ./keybindings/tab.nix
    ./keybindings/resize.nix
    ./keybindings/move.nix
    ./keybindings/scroll.nix
    ./keybindings/search.nix
    ./keybindings/session.nix
    ./keybindings/helpers.nix
    ./keybindings/focus.nix
    ./keybindings/pagescroll.nix
    ./keybindings/entersearch.nix
    ./keybindings/rename.nix
    ./keybindings/mode.nix
  ];

  home.packages = with pkgs; [ zellij ];

  programs.zellij.enable = true;

  programs.zellij.settings = {
    theme = "material-gruvbox";

    simplified_ui = false;
    default_mode = "normal";
    default_shell = "/etc/profiles/per-user/${username}/bin/nu";
    default_cwd = "";
    default_layout = "default";
    mouse_mode = false;
    pane_frames = true;
    mirror_session = true;
    on_force_close = "detach";
    scroll_buffer_size = 10000;
    copy_command = "wl-copy";
    copy_clipboard = "system";
    copy_on_select = false;
    scrollback_editor = "/etc/profiles/per-user/${username}/bin/hx";
    session_name = "main";
    attach_to_session = true;
    auto_layout = true;
    session_serialization = true;
    serialize_pane_viewport = false;
    scrollback_lines_to_serialize = 10000;
    styled_underlines = true;
    serialization_interval = 10000;
    disable_session_metadata = false;
    stacked_resize = true;
    show_startup_tips = false;
    show_release_notes = true;
    support_kitty_keyboard_protocol = true;

    keybinds._props.clear-defaults = false;

    plugins._children = [
      {
        compact-bar._props.location = "zellij:compact-bar";
      }
      {
        configuration._props.location = "zellij:configuration";
      }
      {
        filepicker._props.location = "zellij:strider";
        filepicker._children = [
          { cwd._args = [ "/" ]; }
        ];
      }
      {
        plugin-manager._props.location = "zellij:plugin-manager";
      }
      {
        session-manager._props.location = "zellij:session-manager";
      }
      {
        status-bar._props.location = "zellij:status-bar";
      }
      {
        strider._props.location = "zellij:strider";
      }
      {
        tab-bar._props.location = "zellij:tab-bar";
      }
      {
        welcome-screen._props.location = "zellij:session-manager";
        welcome-screen._children = [
          { welcome_screen._args = [ true ]; }
        ];
      }
    ];

    load_plugins = { };
  };

  programs.zellij.themes = {
    material-gruvbox.themes.material-gruvbox = {
      fg._args = [
        212
        190
        152
      ];
      bg._args = [
        29
        32
        33
      ];
      black._args = [
        0
        0
        0
      ];
      red._args = [
        234
        105
        98
      ];
      green._args = [
        169
        182
        101
      ];
      yellow._args = [
        216
        166
        87
      ];
      blue._args = [
        125
        174
        163
      ];
      magenta._args = [
        211
        134
        155
      ];
      cyan._args = [
        125
        174
        163
      ];
      white._args = [
        221
        199
        161
      ];
      orange._args = [
        231
        138
        78
      ];
    };
  };

}
