{ lib, ... }:
{
  programs.zellij.extraConfig = lib.mkAfter ''
    shared_among "scroll" "search" {
        bind "left" { PageScrollUp; }
        bind "down" { ScrollDown; }
        bind "up" { ScrollUp; }
        bind "right" { PageScrollDown; }

        bind "h" { PageScrollUp; }
        bind "j" { ScrollDown; }
        bind "k" { ScrollUp; }
        bind "l" { PageScrollDown; }

        bind "PageDown" { PageScrollDown; }
        bind "PageUp" { PageScrollUp; }

        bind "d" { HalfPageScrollDown; }
        bind "u" { HalfPageScrollUp; }

        bind "Ctrl f" { PageScrollDown; }
        bind "Ctrl b" { PageScrollUp; }

        bind "Ctrl c" { ScrollToBottom; SwitchToMode "normal"; }
    }
  '';
}
