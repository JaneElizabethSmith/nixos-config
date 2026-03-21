{ ... }:
{
  programs.zellij.settings.keybinds.pane._children = [
    # Arrow Keys
    {
      bind._args = [ "left" ];
      bind._children = [
        { MoveFocus._args = [ "left" ]; }
      ];
    }

    {
      bind._args = [ "down" ];
      bind._children = [
        { MoveFocus._args = [ "down" ]; }
      ];
    }
    {
      bind._args = [ "up" ];
      bind._children = [
        { MoveFocus._args = [ "up" ]; }
      ];
    }
    {
      bind._args = [ "right" ];
      bind._children = [
        { MoveFocus._args = [ "right" ]; }
      ];
    }

    # Normal Keys
    {
      bind._args = [ "h" ];
      bind._children = [
        { MoveFocus._args = [ "left" ]; }
      ];
    }
    {
      bind._args = [ "j" ];
      bind._children = [
        { MoveFocus._args = [ "down" ]; }
      ];
    }
    {
      bind._args = [ "k" ];
      bind._children = [
        { MoveFocus._args = [ "up" ]; }
      ];
    }
    {
      bind._args = [ "l" ];
      bind._children = [
        { MoveFocus._args = [ "right" ]; }
      ];
    }

    # New Pane
    {
      bind._args = [ "n" ];
      bind._children = [
        { NewPane = { }; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "d" ];
      bind._children = [
        { NewPane._args = [ "down" ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "r" ];
      bind._children = [
        { NewPane._args = [ "right" ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }

    # Rename Pane
    {
      bind._args = [ "c" ];
      bind._children = [
        { SwitchToMode._args = [ "renamepane" ]; }
        { PaneNameInput._args = [ 0 ]; }
      ];
    }

    # Toggle Pane
    {
      bind._args = [ "e" ];
      bind._children = [
        { TogglePaneEmbedOrFloating = { }; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "w" ];
      bind._children = [
        { ToggleFloatingPanes = { }; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "f" ];
      bind._children = [
        { ToggleFocusFullscreen = { }; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "z" ];
      bind._children = [
        { TogglePaneFrames = { }; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "p" ];
      bind._children = [
        { SwitchFocus = { }; }
      ];
    }

    # Switch Mode
    {
      bind._args = [ "Ctrl p" ];
      bind._children = [
        { TogglePaneFrames = { }; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }

  ];
}
