{ ... }:
{
  programs.zellij.settings.keybinds.search._children = [
    # Search Toggle
    {
      bind._args = [ "c" ];
      bind._children = [
        { SearchToggleOption._args = [ "CaseSensitivity" ]; }
      ];
    }
    {
      bind._args = [ "o" ];
      bind._children = [
        { SearchToggleOption._args = [ "WholeWord" ]; }
      ];
    }
    {
      bind._args = [ "w" ];
      bind._children = [
        { SearchToggleOption._args = [ "Wrap" ]; }
      ];
    }

    # Search Direction
    {
      bind._args = [ "n" ];
      bind._children = [
        { Search._args = [ "down" ]; }
      ];
    }
    {
      bind._args = [ "p" ];
      bind._children = [
        { Search._args = [ "up" ]; }
      ];
    }

  ];
}
