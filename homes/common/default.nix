{ ... }:

{
  imports = [
    ./packages.nix
    modules/qtgtk.nix
    modules/xdg.nix
    ./shell.nix
    ./stylix.nix
  ];
}
