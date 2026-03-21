{ ... }:
{
  programs.zellij.settings.keybinds.tab._children = [
    # Arrow Keys
    {
      bind._args = [ "left" ];
      bind._children = [
        { GoToPreviousTab = { }; }
      ];
    }
    {
      bind._args = [ "down" ];
      bind._children = [
        { GoToNextTab = { }; }
      ];
    }
    {
      bind._args = [ "up" ];
      bind._children = [
        { GoToPreviousTab = { }; }
      ];
    }
    {
      bind._args = [ "right" ];
      bind._children = [
        { GoToNextTab = { }; }
      ];
    }

    # Normal Keys
    {
      bind._args = [ "h" ];
      bind._children = [
        { GoToPreviousTab = { }; }
      ];
    }
    {
      bind._args = [ "j" ];
      bind._children = [
        { GoToNextTab = { }; }
      ];
    }
    {
      bind._args = [ "k" ];
      bind._children = [
        { GoToPreviousTab = { }; }
      ];
    }
    {
      bind._args = [ "l" ];
      bind._children = [
        { GoToNextTab = { }; }
      ];
    }

    # Tab Manipulation
    {
      bind._args = [ "n" ];
      bind._children = [
        { NewTab = { }; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "[" ];
      bind._children = [
        { BreakPaneLeft = { }; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "]" ];
      bind._children = [
        { BreakPaneRight = { }; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "b" ];
      bind._children = [
        { BreakPane = { }; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }

    # Tab Movement
    {
      bind._args = [ "1" ];
      bind._children = [
        { GoToTab._args = [ 1 ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "2" ];
      bind._children = [
        { GoToTab._args = [ 2 ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "3" ];
      bind._children = [
        { GoToTab._args = [ 3 ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "4" ];
      bind._children = [
        { GoToTab._args = [ 4 ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "5" ];
      bind._children = [
        { GoToTab._args = [ 5 ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "6" ];
      bind._children = [
        { GoToTab._args = [ 6 ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "7" ];
      bind._children = [
        { GoToTab._args = [ 7 ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "8" ];
      bind._children = [
        { GoToTab._args = [ 8 ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "9" ];
      bind._children = [
        { GoToTab._args = [ 9 ]; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }

    # Other
    {
      bind._args = [ "r" ];
      bind._children = [
        { SwitchToMode._args = [ "renametab" ]; }
        { TabNameInput._args = [ 0 ]; }
      ];
    }
    {
      bind._args = [ "s" ];
      bind._children = [
        { ToggleActiveSyncTab = { }; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "x" ];
      bind._children = [
        { CloseTab = { }; }
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
    {
      bind._args = [ "tab" ];
      bind._children = [
        { ToggleTab = { }; }
      ];
    }

    # Switch Mode
    {
      bind._args = [ "Ctrl t" ];
      bind._children = [
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }

  ];
}
