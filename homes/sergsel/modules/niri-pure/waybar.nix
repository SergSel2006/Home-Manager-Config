{
  pkgs,
  lib,
  config,
  ...
}:

let
  swap = pkgs.writeShellScriptBin "waybar-swap" ''
    ${pkgs.gawk}/bin/awk '
      /^SwapTotal:/ { total = $2 }
      /^SwapFree:/  { free = $2 }
      END {
        if (total > 0) {
          used = total - free
          printf "{\"text\":\"SW %.0f%%\",\"tooltip\":\"Swap: %.0f MiB used / %.0f MiB total\"}\n",
            100 * used / total, used / 1024, total / 1024
        } else {
          print "{\"text\":\"SW 0%\",\"tooltip\":\"No swap configured\"}"
        }
      }
    ' /proc/meminfo
  '';

  powerMenu = pkgs.writeShellScriptBin "waybar-power-menu" ''
    set -eu
    choice="$(
    printf '%s\n' 'Logout' 'Sleep' 'Power off' 'Reboot' \
    | ${pkgs.fuzzel}/bin/fuzzel --dmenu --prompt 'Power> ')" || exit 0

    case "$choice" in
      Logout)    niri msg action quit ;;
      Sleep)     systemctl suspend ;;
      'Power off') systemctl poweroff ;;
      Reboot)    systemctl reboot ;;
    esac
  '';
in
{
  services.swaync.enable = true;
  programs.waybar = {
    enable = true;
    systemd.enable = true;
    settings.main = {
      layer = "top";
      position = "top";
      height = 36;

      "modules-left" = [
        "niri/workspaces"
        "keyboard-state"
        "niri/language"
        "mpris"
        "niri/window"
      ];
      "modules-center" = [ "clock" ];
      "modules-right" = [
        "backlight"
        "pulseaudio"
        "group/system-monitor"
        "bluetooth"
        "network"
        "group/control-center"
        "custom/power"
      ];

      "niri/workspaces" = {
        format = "{value}";
        "format-window-separator" = " ";
        "disable-scroll" = true;
        "on-scroll-up" = "niri msg action focus-workspace-up";
        "on-scroll-down" = "niri msg action focus-workspace-down";
      };

      "keyboard-state" = {
        capslock = true;
        numlock = true;
        scrolllock = false;
        format = "{name} {icon}";
        "format-icons" = {
          locked = "";
          unlocked = "";
        };
        "tooltip-format" = "Keyboard lock indicators";
      };

      "niri/language" = {
        format = " {short}";
        "on-click" = "niri msg action switch-layout next";
      };

      mpris = {
        format = "{player_icon} {artist} — {title}";
        "format-paused" = " {artist} — {title}";
        "player-icons" = {
          default = "♫";
          mpv = "";
          firefox = "";
        };
        interval = 1;
        "max-length" = 48;
        "on-click" = "${pkgs.playerctl}/bin/playerctl play-pause 2>/dev/null || true";
        "on-click-right" = "${pkgs.playerctl}/bin/playerctl next 2>/dev/null || true";
        "on-scroll-up" = "${pkgs.playerctl}/bin/playerctl next 2>/dev/null || true";
        "on-scroll-down" = "${pkgs.playerctl}/bin/playerctl previous 2>/dev/null || true";
      };

      "niri/window" = {
        format = "{title}";
        "show-empty" = false;
        icon = true;
      };

      clock = {
        format = " {:%a %d %b  %H:%M}";
        "format-alt" = " {:%Y-%m-%d %H:%M:%S}";
        "tooltip-format" = "<big>{:%B %Y}</big>\n<tt><small>{calendar}</small></tt>";
        "interval" = 1;
      };

      backlight = {
        format = "{icon} {percent}%";
        "format-icons" = [
          ""
          ""
        ];
        "tooltip-format" = "Brightness: {percent}%";
        "scroll-step" = 5.0;
      };

      pulseaudio = {
        format = "{icon} {volume}%";
        "format-muted" = "󰖁 muted";
        "format-icons" = {
          default = [
            ""
            ""
            ""
          ];
        };
        "scroll-step" = 5;
        "on-click" = "${pkgs.pavucontrol}/bin/pavucontrol";
        "tooltip-format" = "{desc}\nVolume: {volume}%";
      };

      "group/system-monitor" = {
        orientation = "horizontal";
        drawer = {
          "click-to-reveal" = true;
          "transition-duration" = 250;
          "transition-left-to-right" = false;
        };
        modules = [
          "cpu"
          "temperature"
          "memory"
          "custom/swap"
        ];
      };

      cpu = {
        format = " {usage}%";
        "tooltip-format" = "CPU utilization: {usage}%";
        "interval" = 2;
        states = {
          warning = 70;
          critical = 90;
        };
      };

      temperature = {
        format = " {temperatureC}°";
        "tooltip-format" = "Temperature: {temperatureC}°C";
        "critical-threshold" = 80;
        "interval" = 5;
      };

      memory = {
        format = " {used:0.1f}G";
        "tooltip-format" = "RAM: {used:0.1f} GiB used / {total:0.1f} GiB";
        "interval" = 5;
      };

      "custom/swap" = {
        exec = "${swap}/bin/waybar-swap";
        "return-type" = "json";
        format = "{}";
        interval = 10;
      };

      bluetooth = {
        format = " {status}";
        "format-connected" = " {device_alias}";
        "format-disabled" = "󰂲 off";
        "format-off" = "󰂲 off";
        "tooltip-format" = "{status}\n{num_connections} connected";
        "on-click" = "${pkgs.blueman}/bin/blueman-manager";
      };

      network = {
        format-wifi = " {essid}";
        format-ethernet = "󰈀 {ipaddr}";
        format-disconnected = "󰖪 offline";
        "tooltip-format-wifi" = "{essid} ({signalStrength}%)\n{ipaddr}";
        "tooltip-format-ethernet" = "{ifname}\n{ipaddr}";
        "tooltip-format-disconnected" = "Network disconnected";
        "on-click-right" = "${pkgs.networkmanager}/bin/nmcli device wifi list";
      };

      "group/control-center" = {
        orientation = "horizontal";
        modules = [
          "custom/notifications"
          "tray"
        ];
      };

      tray = {
        "icon-size" = 17;
        spacing = 8;
        "show-passive-items" = true;
      };

      "custom/notifications" = {
        exec = "${pkgs.swaynotificationcenter}/bin/swaync-client -swb";
        "return-type" = "json";
        format = "{icon} {text}";
        "format-icons" = {
          notification = "";
          none = "";
          "dnd-notification" = "";
          "dnd-none" = "";
          "inhibited-notification" = "";
          "inhibited-none" = "";
          "dnd-inhibited-notification" = "";
          "dnd-inhibited-none" = "";
        };
        "on-click" = "${pkgs.swaynotificationcenter}/bin/swaync-client -t -sw";
        "on-click-right" = "${pkgs.swaynotificationcenter}/bin/swaync-client -d -sw";
        tooltip = true;
      };

      "custom/power" = {
        format = "";
        tooltip = true;
        "tooltip-format" = "Power menu";
        "on-click" = "${powerMenu}/bin/waybar-power-menu";
      };
    };
    style = lib.mkAfter ''
      * {
        font-family: "${config.stylix.fonts.sansSerif.name}",
          "Font Awesome 6 Free", "Font Awesome 6 Brands", sans-serif;
        font-size: 14px;
        min-height: 0;
      }

      window#waybar {
        background: transparent;
        color: @base05;
        margin: 0 10px;
      }

      box.module {
        background: @base01;
        border: 1px solid @base0D;
        border-radius: 8px;
        padding: 0 8px;
        margin: 0 2px;
      }
      label.module {
        background: @base01;
        border: 1px solid @base0D;
        border-radius: 8px;
        padding: 0 8px;
        margin: 0 2px;
        color: @base05;
      }



      #workspaces {
        padding: 0px;
      }
      #workspaces button {
        color: @base04;
        background: transparent;
        border: 0;
        border-radius: 8px;
        padding: 0 8px;
      }

      #workspaces button.focused,
      #workspaces button.hover,
      #workspaces button.active {
        color: @base0D;
        background: @base02;
      }

      #workspaces button.urgent {
        color: @base08;
      }

      #pulseaudio.muted,
      #network.disconnected,
      #bluetooth.disabled {
        color: @base03;
      }
      #keyboard-state label {
        margin: 2px;
      }
      #keyboard-state label.locked {
        color: @base0A;
      }

      #custom-notifications {
        border-right: 0;
        padding-right: 0px;
        margin-right: 0px;
        border-radius: 8px 0px 0px 8px;
      }

      #tray {
        border-left: 0;
        margin-left: 0;
        border-radius: 0px 8px 8px 0px;
      }

      #group-system-monitor,
      #group-control-center
      {
        margin: 0 2px;
      }

      #cpu.warning,
      #temperature.critical {
        color: @base0A;
      }

      #cpu.critical {
        color: @base08;
      }

      #custom-power {
        color: @base08;
      }

      tooltip {
        color: @base05;
        background: @base00;
        border: 1px solid @base02;
        border-radius: 8px;
      }
    '';
  };
  stylix.targets.waybar = {
    enable = true;
    addCss = false;
    colors.enable = true;
    fonts.enable = true;
    font = "sansSerif";
  };
}
