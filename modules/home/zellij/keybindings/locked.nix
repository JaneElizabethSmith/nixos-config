{ ... }:
{
  programs.zellij.settings.keybinds.locked._children = [
    {
      bind._args = [ "Ctrl g" ];
      bind._children = [
        { SwitchToMode._args = [ "normal" ]; }
      ];
    }
  ];
}
