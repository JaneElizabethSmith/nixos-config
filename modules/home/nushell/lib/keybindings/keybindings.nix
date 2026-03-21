{ lib, ... }:

let
  control = import ./control.nix { inherit lib; };
  copy = import ./copy.nix { inherit lib; };
  cut = import ./cut.nix { inherit lib; };
  delete = import ./delete.nix { inherit lib; };
  menu = import ./menu.nix { inherit lib; };
  move = import ./move.nix { inherit lib; };
  paste = import ./paste.nix { inherit lib; };
  select = import ./select.nix { inherit lib; };
  transformation = import ./transformation.nix { inherit lib; };
in
{
  programs.nushell.settings.keybindings =
    control ++ copy ++ cut ++ delete ++ menu ++ move ++ paste ++ select ++ transformation;
}
