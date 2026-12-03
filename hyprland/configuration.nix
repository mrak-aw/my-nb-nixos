{ config, pkgs, pkgs-unstable, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./FixFHS.nix
  ];

  ############################################################################
  # BOOT / KERNEL
  ############################################################################

  boot.kernelPackages = pkgs.linuxPackages_zen;

  boot.initrd.availableKernelModules = [ "uas" ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 5;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.blacklistedKernelModules = [ ];
  boot.kernelModules = [ "i2c-dev" ];
  boot.extraModulePackages = with config.boot.kernelPackages; [ ];
  hardware.firmware = with pkgs; [ linux-firmware ];
  hardware.enableRedistributableFirmware = true;
  hardware.i2c.enable = true;

  ############################################################################
  # GRAPHICS / WAYLAND / QT
  ############################################################################

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [ intel-vaapi-driver libvdpau-va-gl ];
  };

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "i965";
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
    XDG_SESSION_TYPE = "wayland";
    # Нужно Dolphin / kbuildsycoca6 для корректного меню "Открыть с помощью" вне Plasma
    XDG_MENU_PREFIX = "plasma-";
    XCURSOR_THEME = "Adwaita";
    XCURSOR_SIZE = "24";
    HYPRCURSOR_SIZE = "24";
  };

  # Устанавливает libsForQt5.qt5ct и qt6Packages.qt6ct + системные пути плагинов Qt
  qt = {
    enable = true;
    platformTheme = "qt5ct";
  };

  ############################################################################
  # SHELL
  ############################################################################

  programs.fish.enable = true;
  users.defaultUserShell = pkgs.fish;

  ############################################################################
  # LOCALE / TIME / KEYBOARD
  ############################################################################

  time.timeZone = "Europe/Moscow";

  i18n.defaultLocale = "ru_RU.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  services.xserver.xkb = {
    layout = "us,ru,ua";
    variant = ",";
    options = "grp:caps_toggle";
  };

  ############################################################################
  # FONTS (SYSTEM)
  ############################################################################

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    liberation_ttf
    adwaita-fonts
    corefonts
    hack-font
    font-awesome
    material-symbols
    nerd-fonts.symbols-only
  ];

  ############################################################################
  # HYPRLAND / DESKTOP ENVIRONMENT
  ############################################################################

  services.xserver.enable = false;

  services.displayManager.sddm = {
    enable = true;
    package = pkgs.kdePackages.sddm;
    wayland.enable = true;
  };
  services.displayManager.defaultSession = "hyprland-uwsm";

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  hardware.bluetooth.enable = true;
  services.blueman.enable = true;
  programs.nm-applet.enable = true;
  programs.dconf.enable = true;

  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  services.printing.enable = true;
  services.fstrim.enable = true;   # SSD/NVMe MAINTENANCE

  programs.throne = {
    enable = true;
    tunMode.enable = true;
  };

  virtualisation.libvirtd.enable = true;

  ############################################################################
  # POLKIT / PAM
  ############################################################################

  security.polkit.enable = true;
  security.pam.services.hyprlock = {};

  # Запуск polkit-gnome на NixOS вместо захардкоженного /usr/libexec/...
  systemd.user.services.polkit-gnome-authentication-agent-1 = {
    description = "polkit-gnome-authentication-agent-1";
    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };

  ############################################################################
  # DDCUTIL
  ############################################################################

  users.groups.i2c = {};

  services.udev.extraRules = ''
    KERNEL=="i2c-[0-9]*", GROUP="i2c", MODE="0660"
  '';

  ############################################################################
  # XDG / PORTALS / MENUS / MIME / FLATPAK
  ############################################################################

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.kdePackages.xdg-desktop-portal-kde
    ];
  };

  xdg.menus.enable = true;

  environment.etc."xdg/menus/applications.menu".source =
    "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";

  xdg.mime = {
    enable = true;
    defaultApplications = {
      "text/html" = "librewolf.desktop";
      "x-scheme-handler/http" = "librewolf.desktop";
      "x-scheme-handler/https" = "librewolf.desktop";
      "x-scheme-handler/about" = "librewolf.desktop";
      "x-scheme-handler/unknown" = "librewolf.desktop";
    };
  };

  services.flatpak.enable = true;

  systemd.services.flatpak-repo = {
    wantedBy = [ "multi-user.target" ];
    path = [ pkgs.flatpak ];
    serviceConfig.Type = "oneshot";
    script = ''
      flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    '';
  };

  ############################################################################
  # AUDIO (PipeWire)
  ############################################################################

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  ############################################################################
  # USERS
  ############################################################################

  users.groups.nixuser = {};

  users.users."nixuser" = {
    isNormalUser = true;
    group = "nixuser";
    description = "nixuser";
    extraGroups = [ "networkmanager" "wheel" "i2c" "kvm" "libvirtd" "adbusers" ];
    packages = with pkgs; [ ];
  };

  ############################################################################
  # DOTFILES (HYPRLAND / WAYBAR / ROFI / SWAYNC / MATUGEN / WOFI)
  ############################################################################

  system.activationScripts.hyprlandDotfiles = {
    deps = [ "users" "groups" ];
    text = "${pkgs.writeShellScript "sync-hyprland-dotfiles" ''
      set -euo pipefail
      export PATH="${pkgs.lib.makeBinPath [ pkgs.coreutils pkgs.findutils ]}:$PATH"

      src="${./config}"
      dst="/home/nixuser/.config"

      mkdir -p "$dst" \
        "$dst/foot" \
        "$dst/gtk-3.0" \
        "$dst/gtk-4.0" \
        "$dst/qt5ct/colors" \
        "$dst/qt6ct/colors" \
        "/home/nixuser/.local/share/color-schemes" \
        "/home/nixuser/Pictures/Screenshots" \
        "/home/nixuser/Pictures/wallpapers"

      # Статические конфиги и скрипты синхронизируются как обычные файлы
      # (нужно для относительных @import и +x прав), а цветовые файлы matugen
      # записываются только при отсутствии, чтобы не затирать смену темы.
      while IFS= read -r -d "" rel; do
        rel="''${rel#./}"
        target="$dst/$rel"
        mkdir -p "$(dirname "$target")"
        case "$rel" in
          hypr/colors.lua|hypr/hyprlock/colors.conf|waybar/colors.css|swaync/colors.css|rofi/colors.rasi|wofi/style.css|wofi/wallpaper-switcher/style.css)
            if [ ! -e "$target" ]; then
              install -m 644 "$src/$rel" "$target"
            fi
            ;;
          *.sh)
            install -m 755 "$src/$rel" "$target"
            ;;
          *)
            install -m 644 "$src/$rel" "$target"
            ;;
        esac
      done < <(cd "$src" && find . -type f -print0)

      chown -R nixuser:nixuser "$dst"
      chown nixuser:nixuser \
        "/home/nixuser/.local" \
        "/home/nixuser/.local/share" \
        "/home/nixuser/.local/share/color-schemes" \
        "/home/nixuser/Pictures" \
        "/home/nixuser/Pictures/Screenshots" \
        "/home/nixuser/Pictures/wallpapers"
    ''}";
  };

  ############################################################################
  # FILESYSTEMS / MOUNTS
  ############################################################################

  fileSystems."/" = {
    fsType = "btrfs";
    options = [ "compress=zstd" "noatime" ];
  };

  ############################################################################
  # PACKAGES
  ############################################################################

  environment.systemPackages = with pkgs; [

    # base systemPackages
    git
    btop
    neovim
    scrcpy
    ffmpeg
    fastfetch
    android-tools
    dotnet-sdk_8
    ddcutil
    usbutils
    p7zip
    unrar
    qemu
    OVMF

    # Hyprland & Wayland обвязка (Linux-cofiguration)
    foot
    rofi
    wofi
    waybar
    awww
    matugen
    hypridle
    hyprlock
    hyprshot
    swappy
    hyprcursor
    wl-clipboard
    cliphist
    polkit_gnome
    swaynotificationcenter
    grim
    slurp
    brightnessctl
    playerctl
    pavucontrol
    lxqt.pavucontrol-qt
    jq
    curl
    gawk
    adwaita-icon-theme
    nwg-look
    gapless

    # Dolphin, темы KDE/Qt (breeze.colors / qt6ct) и DE-утилиты
    kdePackages.dolphin
    kdePackages.kio
    kdePackages.kio-extras
    kdePackages.kio-fuse
    kdePackages.kservice
    kdePackages.qtsvg
    kdePackages.kiconthemes
    kdePackages.breeze
    kdePackages.breeze-icons
    kdePackages.qqc2-desktop-style
    kdePackages.kdegraphics-thumbnailers
    kdePackages.ffmpegthumbs
    kdePackages.filelight
    kdePackages.kcalc
    kdePackages.ark
    gnome-disk-utility
    shared-mime-info
    throne

    # Браузер и пользовательский софт
    pkgs-unstable.librewolf

    # Примечание по программам из hyprland.lua, которых нет в nixpkgs:
    # - materialgram и codium ставятся через flatpak (Flathub настроен выше)
    # - antigravity (~/Portables-Apps/...) запускается за счёт FixFHS.nix (nix-ld/appimage)
    # - helium и legacy-launcher отсутствуют в официальном nixpkgs (через AppImage/overlay/flatpak)
  ];

  ############################################################################
  # ZRAM
  ############################################################################

  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 100;
    #memoryMax = 2 * 1024 * 1024 * 1024;
    priority = 100;
  };

  boot.kernel.sysctl = {
    "vm.swappiness" = 180;
    "vm.watermark_boost_factor" = 0;
    "vm.watermark_scale_factor" = 125;
    "vm.page-cluster" = 0;
  };

  services.earlyoom.enable = true;

  ############################################################################
  # NIX GARBAGE COLLECTION
  ############################################################################

  nix.gc.automatic = true;
  nix.gc.options = "--delete-older-than 7d";

  ############################################################################
  # NETWORKING
  ############################################################################

  networking.hostName = "nix-nb";
  networking.networkmanager.enable = true;

  ############################################################################
  # SYSTEM / NIX
  ############################################################################

  nix.daemonCPUSchedPolicy = "idle";
  nix.daemonIOSchedClass = "idle";
  nix.daemonIOSchedPriority = 7;

  nix.settings = {
    max-jobs = "auto";
    cores = 2;
  };

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "26.05";
}
