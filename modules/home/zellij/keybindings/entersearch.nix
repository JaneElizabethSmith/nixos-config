{ ... }:
{
  programs.zellij.settings.keybinds.entersearch._children = [
    {
      bind._args = [ "Ctrl c" ];
      bind._children = [
        { SwitchToMode._args = [ "scroll" ]; }
      ];
    }
    {
      bind._args = [ "esc" ];
      bind._children = [
        { SwitchToMode._args = [ "scroll" ]; }
      ];
    }
    {
      bind._args = [ "enter" ];
      bind._children = [
        { SwitchToMode._args = [ "search" ]; }
      ];
    }
  ];
}
