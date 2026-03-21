{ ... }:
{
  programs.zellij.settings.keybinds.renametab._children = [
    {
      bind._args = [ "esc" ];
      bind._children = [
        { UndoRenameTab = { }; }
        { SwitchToMode._args = [ "tab" ]; }
      ];
    }
  ];

  programs.zellij.settings.keybinds.renamepane._children = [
    {
      bind._args = [ "esc" ];
      bind._children = [
        { UndoRenamePane = { }; }
        { SwitchToMode._args = [ "pane" ]; }
      ];
    }
  ];
}
