{ ... }:
{
  programs.zellij.settings.keybinds.scroll._children = [
    # Arrow Keys
    {
      bind._args = [ "Alt left" ];
      bind._children = [
        { MoveFocusOrTab._args = [ "left" ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "Alt down" ];
      bind._children = [
        { MoveFocusOrTab._args = [ "down" ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "Alt up" ];
      bind._children = [
        { MoveFocusOrTab._args = [ "up" ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "Alt right" ];
      bind._children = [
        { MoveFocusOrTab._args = [ "right" ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }

    # Normal Keys
    {
      bind._args = [ "Alt h" ];
      bind._children = [
        { MoveFocusOrTab._args = [ "left" ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "Alt j" ];
      bind._children = [
        { MoveFocusOrTab._args = [ "down" ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "Alt k" ];
      bind._children = [
        { MoveFocusOrTab._args = [ "up" ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "Alt l" ];
      bind._children = [
        { MoveFocusOrTab._args = [ "right" ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }

    # Switch Mode
    #{
    #  bind._args = ["e"];
    #  bind._children = [
    #    { EditScrollBack = {}; }
    #    { SwitchToMode._args = ["normal"]; }
    #  ];
    #}
    {
      bind._args = [ "s" ];
      bind._children = [
        { SwitchToMode._args = [ "entersearch" ]; }
        { SearchInput._args = [ 0 ]; }
      ];
    }

  ];
}
