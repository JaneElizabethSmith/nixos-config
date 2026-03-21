{ ... }:
{
  programs.nushell.settings.completions = {
    case_sensitive = false;
    quick = true;
    partial = true;
    algorithm = "prefix";
    external = {
      enable = true;
      max_results = 100;
      completer = null;
    };
    use_ls_colors = false;
  };
}
