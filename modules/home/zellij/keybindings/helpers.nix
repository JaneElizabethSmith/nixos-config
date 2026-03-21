{ lib, ... }:
{
  programs.zellij.extraConfig = lib.mkAfter ''
    shared_except "locked" {
        bind "Alt +" { Resize "Increase"; }
        bind "Alt -" { Resize "Decrease"; }
        bind "Alt =" { Resize "Increase"; }

        bind "Alt f" { ToggleFloatingPanes; }
        bind "Alt n" { NewPane; }

        bind "Alt i" { PreviousSwapLayout; }
        bind "Alt n" { NextSwapLayout; }

        bind "Alt [" { GoToPreviousTab; }
        bind "Alt ]" { GoToNextTab; }

        bind "Ctrl g" { SwitchToMode "locked"; }
        bind "Ctrl q" { Quit; }
    }
  '';
}
