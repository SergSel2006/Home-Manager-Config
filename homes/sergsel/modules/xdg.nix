{ pkgs, ... }:

{
  xdg = {
    configFile = {
      "git-signers" = {
        source = ../dotfiles/allowed-signers;
        target = "git/allowed-signers";
      };
      "vkBasalt" = {
        source = ../dotfiles/vkBasalt.conf;
        target = "vkBasalt/vkBasalt.conf";
      };
    };
    dataFile = {
      "reshade" = {
        source = pkgs.fetchgit {
          url = "https://github.com/renvertere/vk-reshade.git";
          rev = "94df8e74251a5738e8b5676ed9dbd2474ceaed00";
          hash = "sha256-QSICx4ofZHRPInytzxEu2F8tCswzWN/kB6Rgh0Au7Zg=";
        };
        target = "reshade";
      };
    };
    mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = "pcmanfm-qt.desktop";
      "x-scheme-handler/tg" = "org.telegram.desktop.desktop";
      "x-scheme-handler/tonsite" = "org.telegram.desktop.desktop";
      "text/plain" = "org.kde.kate.desktop";
      "image/png" = "qiv.desktop";
      "image/jpeg" = "qiv.desktop";
      "image/webp" = "qiv.desktop";
      "image/*" = "qiv.desktop";
      "text/markdown" = "md.obsidian.Obsidian.desktop";
      "image/gif" = "mpv.desktop";
    };
  };
    autostart.entries = [
      "${pkgs.retroshare}/share/applications/retroshare.desktop"
      "${pkgs.steam}/share/applications/steam.desktop"
      "${pkgs.telegram-desktop}/share/applications/org.telegram.desktop.desktop"
      "${pkgs.easyeffects}/share/applications/com.github.wwmm.easyeffects.desktop"
      "${pkgs.yandex-music}/share/applications/yandex-music.desktop"
      "${pkgs.librewolf}/share/applications/librewolf.desktop"
    ];
  };
}
