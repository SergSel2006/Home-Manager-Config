{ ... }:

{
  imports = [
    ./main.nix
    ./waybar.nix
  ];
  programs.fuzzel = {
    enable = true;
  };
  programs.swaylock = {
    enable = true;
  };
  stylix.targets.fuzzel.enable = true;
  stylix.targets.swaylock.enable = true;
  services.awww.enable = true;
}
