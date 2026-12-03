{pkgs, ...}:

{
  stylix = {
    enable = true;
    base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";
    image = ./wallpapers/nix.png;
    opacity = {
      desktop = 0.1;
      applications = 0.8;
      terminal = 0.4;
      popups = 0.1;
    };
    cursor = {
      package = pkgs.bibata-cursors-translucent;
      name = "Bibata_Ghost";
      size = 32;
    };
    fonts = {
      sansSerif = {
        name = "mononoki Nerd Font Propo";
        package = pkgs.nerd-fonts.mononoki;
      };
      monospace = {
        name = "mononoki Nerd Font Mono";
	package = pkgs.nerd-fonts.mononoki;
      };
      serif = {
        name = "Libertinus Serif";
	package = pkgs.libertinus;
      };
      sizes = {
        applications = 14;
	desktop = 11;
	popups = 14;
	terminal = 16;
      };
    };
    icons = {
      enable = true;
      package = pkgs.tela-circle-icon-theme;
      dark = "Tela-circle";
      light = "Tela-circle";
    };
    polarity = "dark";
    autoEnable = true;
  };

}
