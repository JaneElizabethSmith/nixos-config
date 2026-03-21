{ ... }:
{
  programs.zellij.settings.keybinds.session._children = [
    # Configuration
    {
      bind._args = [ "c" ];
      bind._children = [
        {
          LaunchOrFocusPlugin._args = [ "configuration" ];
          LaunchOrFocusPlugin._children = [
            { floating._args = [ true ]; }
            { move_to_focused_tab = [ true ]; }
          ];
          SwitchToMode._args = [ "normal" ];
        }
      ];
    }

    # Plugin Manager
    {
      bind._args = [ "p" ];
      bind._children = [
        {
          LaunchOrFocusPlugin._args = [ "plugin-manager" ];
          LaunchOrFocusPlugin._children = [
            { floating._args = [ true ]; }
            { move_to_focused_tab = [ true ]; }
          ];
          SwitchToMode._args = [ "normal" ];
        }
      ];
    }

    # Session Manager
    {
      bind._args = [ "w" ];
      bind._children = [
        {
          LaunchOrFocusPlugin._args = [ "session-manager" ];
          LaunchOrFocusPlugin._children = [
            { floating._args = [ true ]; }
            { move_to_focused_tab = [ true ]; }
          ];
          SwitchToMode._args = [ "normal" ];
        }
      ];
    }

    # Switch Mode
    {
      bind._args = [ "Ctrl o" ];
      bind._children = [
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }

  ];
}
