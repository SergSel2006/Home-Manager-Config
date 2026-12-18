{
  config,
  pkgs,
  ...
}:

{
  programs.niri = {
    enable = true;
    settings = {
      screenshot-path = "~/Изображения/Снимки Экрана/Снимок %Y-%m-%d %H-%M-%S.png";
      prefer-no-csd = true;
      workspaces = {
        "chats" = {
          name = "󰻞 Чатики";
        };
        "music" = {
          name = "󰝚 Музыка";
        };
        "games" = {
          name = "󰺷 Игры";
        };
      };
      input = {
        keyboard = {
          numlock = true;
          xkb = {
            layout = "us,ru";
            options = "grp:caps_toggle,compose:ralt";
          };
        };
        touchpad = {
          natural-scroll = true;
          tap = true;
        };
      };
      outputs = {
        "eDP-1" = {
          mode = {
            width = 1920;
            height = 1080;
            refresh = 60.001;
          };
          variable-refresh-rate = true;
        };
      };
      layout = {
        border = {
          enable = true;
          width = 1;
        };
        focus-ring.enable = false;
        gaps = 4;
        preset-column-widths = [
          { proportion = 1. / 3.; }
          { proportion = 1. / 2.; }
          { proportion = 2. / 3.; }
        ];
        struts = {
          left = 4;
          right = 4;
        };
      };
      animations = {
        enable = true;
        horizontal-view-movement.kind.easing = {
          curve = "ease-out-expo";
          duration-ms = 300;
        };
        overview-open-close.kind.easing = {
          curve = "ease-out-cubic";
          duration-ms = 250;
        };
        screenshot-ui-open.kind.easing = {
          curve = "ease-out-quad";
          duration-ms = 200;
        };
        window-close.kind.easing = {
          curve = "ease-out-expo";
          duration-ms = 500;
        };
        window-movement.kind.easing = {
          curve = "ease-out-expo";
          duration-ms = 300;
        };
        window-open.kind.easing = {
          curve = "cubic-bezier";
          curve-args = [
            0.500000
            1.450000
            0.600000
            1
          ];
          duration-ms = 300;
        };
        window-resize.kind.easing = {
          curve = "ease-out-expo";
          duration-ms = 300;
        };
        workspace-switch.kind.spring = {
          damping-ratio = 0.8;
          epsilon = 0.0001;
          stiffness = 1000;
        };
      };
      window-rules = [
        {
          clip-to-geometry = true;
          geometry-corner-radius = 16.0;
          draw-border-with-background = false;
        }
        {
          matches = [
            { app-id = "^Alacritty$"; }
          ];
          background-effect = {
            blur = true;
            xray = false;
          };
        }
        {
          matches = [
            {
              app-id = "^retroshare$";
              title = "^retroshare$";
            }
          ];
          open-floating = true;
          open-focused = false;
          default-floating-position = {
            x = 32;
            y = 32;
            relative-to = "bottom-right";
          };
        }
        {
          matches = [
            {
              app-id = "^librewolf$";
              title = "^Картинка в картинке$";
            }
            {
              app-id = "^librewolf$";
              title = "^Picture-in-Picture$";
            }
          ];
          open-floating = true;
          default-column-width.fixed = 480;
          default-window-height.fixed = 270;
          default-floating-position = {
            x = 32;
            y = 32;
            relative-to = "top-right";
          };
          open-focused = false;
        }
        {
          matches = [
            { app-id = "^org\\.keepassxc\\.KeePassXC$"; }
            { title = "^OpenSSH Authentication Passphrase request$"; }
          ];
          block-out-from = "screen-capture";
        }
        {
          matches = [
            {
              app-id = "^com.github.wwmm.easyeffects$";
              at-startup = true;
            }
            {
              app-id = "^yandexmusic$";
              at-startup = true;
            }
          ];
          open-on-workspace = config.programs.niri.settings.workspaces."music".name;
        }
        {
          matches = [
            {
              app-id = "^steam$";
              at-startup = true;
            }
          ];
          open-on-workspace = config.programs.niri.settings.workspaces."games".name;
        }
        {
          matches = [
            {
              app-id = "^pcmanfm-qt$";
              title = "^Перемещение файлов$";
            }
            {
              app-id = "^pcmanfm-qt$";
              title = "^Вставлен съёмный носитель$";
            }
            {
              app-id = "^pcmanfm-qt&";
              title = "^Копирование файлов$";
            }
            {
              app-id = "^lxqt-archiver$";
              title = "^Ход операции$";
            }
          ];
          open-floating = true;
          open-focused = false;
        }
      ];
      layer-rules = [
        {
          matches = [
            { namespace = "^launcher$"; }
          ];
          baba-is-float = true;
          background-effect = {
            xray = false;
            blur = true;
          };
        }
      ];
      spawn-at-startup = [
        {
          command = [
            "${pkgs.awww}/bin/awww"
            "img"
            "${config.stylix.image}"
          ];
        }
      ];
      binds = {
        "Mod+A".action.focus-column-left = [ ];
        "Mod+S".action.focus-window-down = [ ];
        "Mod+W".action.focus-window-up = [ ];
        "Mod+D".action.focus-column-right = [ ];
        "Mod+E".action.spawn = [ "fuzzel" ];
        "Mod+L".action.spawn = [ "swaylock" ];
        "XF86AudioRaiseVolume".action.spawn = [
          "${pkgs.wireplumber}/bin/wpctl"
	  "set-volume"
	  "@DEFAULT_AUDIO_SINK@"
	  "5%+"
        ];
        "XF86AudioLowerVolume".action.spawn = [
          "${pkgs.wireplumber}/bin/wpctl"
	  "set-volume"
	  "@DEFAULT_AUDIO_SINK@"
	  "5%-"
        ];
        "XF86AudioMute".action.spawn = [
          "${pkgs.wireplumber}/bin/wpctl"
	  "set-mute"
	  "@DEFAULT_AUDIO_SINK@"
	  "toggle"
        ];
        "Mod+T".action.spawn = [ "alacritty" ];
        "XF86MonBrightnessUp".action.spawn = [
          "${pkgs.brightnessctl}/bin/brightnessctl"
	  "s"
	  "5%+"
	  ];
        "XF86MonBrightnessDown".action.spawn = [
          "${pkgs.brightnessctl}/bin/brightnessctl"
	  "s"
	  "5%-"
        ];
        "Mod+Ctrl+A".action.move-column-left = [ ];
        "Mod+Ctrl+S".action.move-window-down = [ ];
        "Mod+Ctrl+W".action.move-window-up = [ ];
        "Mod+Ctrl+D".action.move-column-right = [ ];
        "Mod+F".action.maximize-column = [ ];
        "Mod+Shift+F".action.fullscreen-window = [ ];
        "Mod+WheelScrollUp" = {
          action.focus-workspace-up = [ ];
          cooldown-ms = 150;
        };
        "Mod+WheelScrollDown" = {
          action.focus-workspace-down = [ ];
          cooldown-ms = 150;
        };
        "Mod+1".action.focus-workspace = [ 1 ];
        "Mod+2".action.focus-workspace = [ 2 ];
        "Mod+3".action.focus-workspace = [ 3 ];
        "Mod+4".action.focus-workspace = [ 4 ];
        "Mod+5".action.focus-workspace = [ 5 ];
        "Mod+Ctrl+1".action.move-column-to-workspace = [ 1 ];
        "Mod+Ctrl+2".action.move-column-to-workspace = [ 2 ];
        "Mod+Ctrl+3".action.move-column-to-workspace = [ 3 ];
        "Mod+Ctrl+4".action.move-column-to-workspace = [ 4 ];
        "Mod+Ctrl+5".action.move-column-to-workspace = [ 5 ];
        "Mod+Q" = {
          repeat = false;
          action.close-window = [ ];
        };
        "Mod+X".action.consume-or-expel-window-left = [ ];
        "Mod+C".action.consume-or-expel-window-right = [ ];
        "Mod+Z".action.toggle-column-tabbed-display = [ ];
        "Mod+V".action.toggle-window-floating = [ ];
        "Mod+Shift+v".action.switch-focus-between-floating-and-tiling = [ ];
        "Mod+R".action.switch-preset-column-width = [ ];
        "Mod+Shift+R".action.switch-preset-window-height = [ ];
        "Mod+Print".action.screenshot = [ ];
        "Mod+Shift+Print".action.screenshot-screen = [ ];
        "Mod+Ctrl+Print".action.screenshot-window = [ ];
      };
      blur = {
        enable = true;
        offset = 3;
        passes = 2;
      };
    };
  };
  stylix.targets.niri.enable = true;
}
