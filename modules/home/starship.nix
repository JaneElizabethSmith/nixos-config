{ pkgs, lib, ... }:
{
  home.packages = with pkgs; [ starship ];

  programs.starship.enable = true;

  programs.starship.enableNushellIntegration = true;

  programs.starship.settings = {

    scan_timeout = 10000;

    format = lib.concatStrings [
      "[█](color_orange)"
      "$os"
      "$username"
      "[](bg:color_yellow fg:color_orange)"
      "$directory"
      "[](fg:color_yellow bg:color_aqua)"
      "$git_branch"
      "$git_status"
      "[](fg:color_aqua bg:color_blue)"
      "$c"
      "$crystal"
      "$dart"
      "$dotnet"
      "$elixir"
      "$elm"
      "$erlang"
      "$gleam"
      "$golang"
      "$haskell"
      "$java"
      "$julia"
      "$kotlin"
      "$lua"
      "$mojo"
      "$nim"
      "$nix_shell"
      "$nodejs"
      "$ocaml"
      "$perl"
      "$php"
      "$purescript"
      "$python"
      "$raku"
      "$rlang"
      "$ruby"
      "$rust"
      "$scala"
      "$swift"
      "$vlangn"
      "$zig"
      "[](fg:color_blue bg:color_gray_dark)"
      "$docker_context"
      "$conda"
      "[](fg:color_gray_dark bg:color_gray_light)"
      "$time"
      "[ ](fg:color_gray_light)"
      "$line_break$character"
    ];

    palette = "material_gruvbox";

    palettes.material_gruvbox = {
      color_ivory = "#fbf1c7";
      color_gray_light = "#3c3836";
      color_gray_dark = "#665c54";
      color_blue = "#458588";
      color_aqua = "#689d6a";
      color_orange = "#d65d0e";
      color_purple = "#b16286";
      color_red = "#cc241d";
      color_yellow = "#d79921";
    };

    os = {
      disabled = false;
      style = "bg:color_orange fg:color_ivory";
    };

    os.symbols = {
      AlmaLinux = " ";
      Alpine = " ";
      Amazon = " ";
      Android = " ";
      Arch = "󰣇 ";
      Artix = " ";
      CentOS = " ";
      Debian = " ";
      EndeavourOS = " ";
      Fedora = " ";
      FreeBSD = " ";
      Garuda = " ";
      Gentoo = " ";
      Kali = " ";
      Linux = "󰌽 ";
      Macos = "󰀵 ";
      Manjaro = " ";
      Mint = "󰣭 ";
      NixOS = " ";
      openSUSE = " ";
      OracleLinux = " ";
      Pop = " ";
      Raspbian = " ";
      Redhat = " ";
      RedHatEnterprise = "  ";
      RockyLinux = " ";
      Redox = "󰰟 ";
      Solus = " ";
      SUSE = " ";
      Ubuntu = " ";
      Unknown = " ";
      Void = "  ";
      Windows = " ";
    };

    username = {
      show_always = true;
      style_user = "bg:color_orange fg:color_ivory";
      style_root = "bg:color_orange fg:color_ivory";
      format = "[ $user ]($style)";
    };

    time = {
      disabled = false;
      time_format = "%R";
      style = "bg:color_gray_light";
      format = "[[  $time ](fg:color_ivory bg:color_gray_light)]($style)";
    };

    line_break = {
      disabled = false;
    };

    character = {
      disabled = false;
      success_symbol = "[>](bold fg:color_aqua)";
      error_symbol = "[>](bold fg:color_orange)";
    };

    directory = {
      style = "fg:color_ivory bg:color_yellow";
      format = "[ $path ]($style)";
      truncation_length = 3;
      truncation_symbol = "…/";
    };

    git_branch = {
      symbol = "";
      style = "bg:color_aqua";
      format = "[[ $symbol $branch ](fg:color_ivory bg:color_aqua)]($style)";
    };

    git_status = {
      style = "bg:color_aqua";
      format = "[[($all_status$ahead_behind )](fg:color_ivory bg:color_aqua)]($style)";
    };

    c = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    crystal = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    dart = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    dotnet = {
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    elixir = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    elm = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    erlang = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    gleam = {
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    golang = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    haskell = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    java = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    julia = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    kotlin = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    lua = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    mojo = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    nim = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    nix_shell = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    nodejs = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    ocaml = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    perl = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    php = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    purescript = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    python = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    raku = {
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    rlang = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    ruby = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    rust = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    scala = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    swift = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    vlang = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    zig = {
      symbol = "";
      style = "bg:color_blue";
      format = "[[ $symbol( $version) ](fg:color_ivory bg:color_blue)]($style)";
    };

    docker_context = {
      symbol = "";
      style = "bg:color_gray_dark";
      format = "[[ $symbol( $context) ](fg:#83a598 bg:color_gray_dark)]($style)";
    };

    conda = {
      style = "bg:color_gray_dark";
      format = "[[ $symbol( $environment) ](fg:#83a598 bg:color_gray_dark)]($style)";
    };

  };

}
