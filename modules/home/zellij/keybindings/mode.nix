{ lib, ... }:
{
  programs.zellij.extraConfig = lib.mkAfter ''
    shared_except "locked" "move" {
        bind "Ctrl h" { SwitchToMode "move"; }
    }

    shared_except "locked" "session" {
        bind "Ctrl o" { SwitchToMode "session"; }
    }

    shared_except "locked" "scroll" "search" {
        bind "Ctrl s" { SwitchToMode "scroll"; }
    }

    shared_except "locked" "tab" {
        bind "Ctrl t" { SwitchToMode "tab"; }
    }

    shared_except "locked" "pane" {
        bind "Ctrl p" { SwitchToMode "pane"; }
    }

    shared_except "locked" "resize" {
        bind "Ctrl n" { SwitchToMode "resize"; }
    }

    shared_except "normal" "locked" "entersearch" {
        bind "enter" { SwitchToMode "normal"; }
    }

    shared_except "normal" "locked" "entersearch" "renametab" "renamepane" {
        bind "esc" { SwitchToMode "normal"; }
    }

    shared_among "pane" {
        bind "x" { CloseFocus; SwitchToMode "normal"; }
    }

    shared_among "renametab" "renamepane" {
        bind "Ctrl c" { SwitchToMode "normal"; }
    }

    shared_among "session" {
        bind "d" { Detach; }
    }
  '';
}
