{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:

{
  imports = [
    ../common
    modules/niri-pure
    modules/xdg.nix
    modules/mpv.nix
    inputs.nix-flatpak.homeManagerModules.nix-flatpak
    # modules/driftwm/main.nix
  ];
  home.username = "sergsel";
  home.homeDirectory = "/home/sergsel";
  home.language.base = "ru_RU.UTF-8";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

  home.packages = [
    pkgs.yandex-music
    (pkgs.prismlauncher.override {
      jdks = [
        pkgs.temurin-jre-bin-17
        pkgs.temurin-jre-bin-21
        pkgs.temurin-jre-bin-25
        pkgs.graalvmPackages.graalvm-ce
      ];
    })
    pkgs.amberol
    pkgs.flatpak
    pkgs.opencode
    pkgs.lxqt.pcmanfm-qt
    pkgs.lxqt.lxqt-archiver
    pkgs.telegram-desktop
    pkgs.pywalfox-native
    pkgs.libreoffice
    pkgs.qbittorrent
    pkgs.retroshare
    pkgs.kdePackages.qqc2-desktop-style
    pkgs.meslo-lgs-nf
    pkgs.zsh-powerlevel10k
    pkgs.kdePackages.kate
    pkgs.obsidian
    pkgs.krita
    pkgs.qiv
    pkgs.easyeffects
    pkgs.vkbasalt
    pkgs.lxqt.lxqt-openssh-askpass
    pkgs.udiskie
    pkgs.gvfs
    pkgs.ffmpegthumbnailer
    pkgs.retroarch
    pkgs.nix-search-tv
    pkgs.ffmpeg
    # pkgs.squeekboard
    pkgs.mission-center
    pkgs.zoom-us
  ];

  services.flatpak = {
    enable = true;
    packages = [
      { appId = "io.github.moooossee.Moose"; origin = "flathub"; }
      { appId = "com.valvesoftware.SteamLink"; origin = "flathub"; }
    ];
  };

  home.file = { };
  services.gnome-keyring.enable = lib.mkForce false;

  age = {
    identityPaths = [ "${config.home.homeDirectory}/.ssh/id_ed25519" ];
    secrets = {
      syncthing-key = {
        file = ./secrets/syncthing-key.age;
      };
      syncthing-cert = {
        file = ./secrets/syncthing-cert.age;
      };
    };
  };
  programs.git = {
    settings = {
      gpg.ssh.allowedSignersFile = "~/.config/git/allowed-signers";
    };
    signing.format = "ssh";
    signing.key = "${config.home.homeDirectory}/.ssh/ssh_keys/SSH";
    signing.signByDefault = true;
  };

  programs.bat = {
    enable = true;
    config = {
      theme = lib.mkDefault "noctalia";
    };
  };
  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
    icons = "auto";
  };

  home.sessionVariables = {
    VISUAL = "kate -b";
    EDITOR = "nvim";
    SSH_ASKPASS = "${pkgs.lxqt.lxqt-openssh-askpass}/bin/lxqt-openssh-askpass";
    TERMINAL = "alacritty";
    LC_ALL = "ru_RU.UTF-8";
    XDG_DATA_DIRS = "$XDG_DATA_DIRS:/var/lib/flatpak/exports/share:$HOME/.local/share/flatpak/exports/share";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
  programs.alacritty = {
    enable = true;
    settings = {
      mouse.bindings = [
        {
          mouse = "WheelUp";
          mods = "Control";
          action = "IncreaseFontSize";
        }
        {
          mouse = "WheelDown";
          mods = "Control";
          action = "DecreaseFontSize";
        }
      ];
    };
  };

  programs.librewolf = {
    enable = true;
    languagePacks = [ "en" "ru" ];
  };
  services.kdeconnect = {
    enable = true;
    indicator = true;
  };
  programs.lutris = {
    enable = true;
  };
  programs.keepassxc = {
    enable = true;
    autostart = true;
  };

  services.udiskie = {
    enable = true;
    tray = "never";
    notify = false;
  };

  services.syncthing = {
    enable = true;
    cert = config.age.secrets.syncthing-cert.path;
    key = config.age.secrets.syncthing-key.path;
  };

  services.ssh-agent.enable = true;

  nixpkgs.config.allowUnfree = true;
  dconf.settings = {
    "org/gnome/desktop/input-sources" = {
      sources = with lib.hm.gvariant; [(mkTuple ["xkb" "us"]) (mkTuple ["xkb" "ru"])];
    };
  };
}
