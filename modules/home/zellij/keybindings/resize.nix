{ ... }:
{
  programs.zellij.settings.keybinds.resize._children = [
    # Arrow Keys - Increase
    {
      bind._args = [ "left" ];
      bind._children = [
        { Resize._args = [ "Increase left" ]; }
      ];
    }
    {
      bind._args = [ "down" ];
      bind._children = [
        { Resize._args = [ "Increase down" ]; }
      ];
    }
    {
      bind._args = [ "up" ];
      bind._children = [
        { Resize._args = [ "Increase up" ]; }
      ];
    }
    {
      bind._args = [ "right" ];
      bind._children = [
        { Resize._args = [ "Increase right" ]; }
      ];
    }

    # Normal Keys - Increase
    {
      bind._args = [ "h" ];
      bind._children = [
        { Resize._args = [ "Increase left" ]; }
      ];
    }
    {
      bind._args = [ "j" ];
      bind._children = [
        { Resize._args = [ "Increase down" ]; }
      ];
    }
    {
      bind._args = [ "k" ];
      bind._children = [
        { Resize._args = [ "Increase up" ]; }
      ];
    }
    {
      bind._args = [ "l" ];
      bind._children = [
        { Resize._args = [ "Increase right" ]; }
      ];
    }

    # Normal Keys - Decrease
    {
      bind._args = [ "H" ];
      bind._children = [
        { Resize._args = [ "Decrease left" ]; }
      ];
    }
    {
      bind._args = [ "J" ];
      bind._children = [
        { Resize._args = [ "Decrease down" ]; }
      ];
    }
    {
      bind._args = [ "K" ];
      bind._children = [
        { Resize._args = [ "Decrease up" ]; }
      ];
    }
    {
      bind._args = [ "L" ];
      bind._children = [
        { Resize._args = [ "Decrease right" ]; }
      ];
    }

    # Special Keys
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
