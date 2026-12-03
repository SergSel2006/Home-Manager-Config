{config, pkgs, ...}:

{
  stylix = {
    targets.qt.enable = true;
    targets.librewolf = {
      enable = true;
      profileNames = [ "default" ];
      firefoxGnomeTheme.enable = true;
    };
    targets.gtk = {
      enable = true;
      flatpakSupport.enable = true;
    };
  };
  qt.kvantum.settings = { 
    General = {
      translucent_windows = true;
      composite = true;
    };
    Hacks = {
      transparent_dolphin_view = true;
      transparent_pcmanfm_sidepane = true;
      transparent_pcmanfm_view = true;
    };
  };
}
