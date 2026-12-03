{ config, pkgs, lib, ... }:
let
  qtct_settings = {
    Appearance = {
      icon_theme = "Papirus-Dark";
      style = "Fusion";
      color_scheme_path = "${config.home.homeDirectory}/.config/qt5ct/colors/noctalia.conf";
      custom_palette = true;
    };
    Fonts = {
      fixed = "\"Adwaita Mono,12\"";
      general = "\"Adwaita Sans,12\"";
    };
    Interface = {
      buttonbox_layout = 2;
      keyboard_scheme = 3;
    };
  };
in
{
  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      monospace = [ "Adwaita mono" ];
      sansSerif = [ "Adwaita Sans Light" ];
      serif = [ "Adwaita Serif" ];
    };
    hinting = "slight";
    subpixelRendering = "rgb";
  };
  qt = {
    enable = lib.mkDefault true;
    platformTheme.name = lib.mkDefault "qtct";
    qt5ctSettings = lib.mkDefault qtct_settings;
    qt6ctSettings = lib.mkDefault qtct_settings;
  };
  gtk = {
    enable = true;
    gtk3.enable = true;
    theme.name = lib.mkDefault "adw-gtk3-dark";
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };
  dconf.enable = true;
}
