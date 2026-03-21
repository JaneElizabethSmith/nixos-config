{ ... }:
{
  programs.nushell.settings.history = {
    max_size = 100000;
    sync_on_enter = true;
    file_format = "plaintext";
    isolation = false;
  };
}
