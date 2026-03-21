{ lib, ... }:
{
  programs.nushell.settings = {
    show_banner = false;

    edit_mode = "emacs";
    buffer_editor = null;
    bracketed_paste = true;
    recursion_limit = 50;

    use_kitty_protocol = false;
    shell_integration = {
      osc2 = true;
      osc7 = true;
      osc8 = true;
      osc9_9 = false;
      osc133 = false;
      osc633 = true;
      reset_application_mode = true;
    };
  };
}
