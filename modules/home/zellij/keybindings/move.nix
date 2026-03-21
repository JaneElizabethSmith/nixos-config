{ ... }:
{
  programs.zellij.settings.keybinds.move._children = [
    # Arrow Keys
    {
      bind._args = [ "left" ];
      bind._children = [
        { MovePane._args = [ "left" ]; }
      ];
    }
    {
      bind._args = [ "down" ];
      bind._children = [
        { MovePane._args = [ "down" ]; }
      ];
    }
    {
      bind._args = [ "up" ];
      bind._children = [
        { MovePane._args = [ "up" ]; }
      ];
    }
    {
      bind._args = [ "right" ];
      bind._children = [
        { MovePane._args = [ "right" ]; }
      ];
    }

    # Normal Keys
    {
      bind._args = [ "h" ];
      bind._children = [
        { MovePane._args = [ "left" ]; }
      ];
    }
    {
      bind._args = [ "j" ];
      bind._children = [
        { MovePane._args = [ "down" ]; }
      ];
    }
    {
      bind._args = [ "k" ];
      bind._children = [
        { MovePane._args = [ "up" ]; }
      ];
    }
    {
      bind._args = [ "l" ];
      bind._children = [
        { MovePane._args = [ "right" ]; }
      ];
    }

    # Move Pane
    {
      bind._args = [ "n" ];
      bind._children = [
        { MovePane = { }; }
      ];
    }
    {
      bind._args = [ "p" ];
      bind._children = [
        { MovePaneBackwards = { }; }
      ];
    }
    {
      bind._args = [ "tab" ];
      bind._children = [
        { MovePane = { }; }
      ];
    }

    # Switch Mode
    {
      bind._args = [ "Ctrl h" ];
      bind._children = [
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }

  ];
}
