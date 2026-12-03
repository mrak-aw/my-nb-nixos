# Память проекта `my-nb-nixos`

## Стек и целевая система
- ОС: NixOS (Flakes), конфигурация хоста `nix-nb` (`x86_64-linux`).
- Ядро и железо: `linuxPackages_zen`, Intel VA-API (`intel-vaapi-driver`, `LIBVA_DRIVER_NAME=i965`), `i2c-dev` для `ddcutil`, `zramSwap` + `earlyoom`, `btrfs` с `compress=zstd,noatime`, `systemd-boot`.
- Сеть и сервисы: `NetworkManager`, `programs.throne` (TUN mode), `virtualisation.libvirtd`, `services.flatpak` (Flathub), `pipewire`, `bluetooth`, `printing`.
- Совместимость с внешними бинарниками: `FixFHS.nix` (`programs.nix-ld`, `programs.appimage`, симлинки `/bin/bash` и `/bin/sh`).

## Структура репозитория
- `./` — основная конфигурация **NixOS + Plasma 6** (`nixos-26.05`, без `home-manager`):
  - `flake.nix` — входы `nixpkgs` (`nixos-26.05`) и `nixpkgs-unstable` (`librewolf`).
  - `configuration.nix` — системные настройки, Plasma 6 + SDDM, пользователь `nixuser` (`fish`), пакеты и `xdg.mime`.
  - `FixFHS.nix` — библиотеки для `nix-ld` и `appimage-run`.
- `./hyprland/` — автономная конфигурация **NixOS + Hyprland** (`nixos-26.11`, без `home-manager`), подготовленная под перенос в `/etc/nixos`:
  - `hyprland/flake.nix` — входы `nixpkgs` (`nixos-26.11`) и `nixpkgs-unstable`.
  - `hyprland/configuration.nix` — Hyprland (`withUWSM = true`), `sddm` на Wayland (`kdePackages.sddm`), `polkit_gnome` user service, `nm-applet`, `blueman`, `gvfs`/`udisks2`/`upower`/`power-profiles-daemon`/`dconf`, `qt.platformTheme = "qt5ct"`, Dolphin + `applications.menu` + `XDG_MENU_PREFIX=plasma-`, софт из `Linux-cofiguration` (`foot`, `rofi`, `waybar`, `awww`, `matugen`, `hypridle`, `hyprlock`, `hyprcursor`, `wl-clipboard`, `cliphist`, `mako`, `grim`, `slurp`, `brightnessctl`, `playerctl`, `pavucontrol`, `nwg-look`, `kdePackages.dolphin` и плагины/темы KDE).
  - `hyprland/FixFHS.nix` — версия для 26.11 без `gtk2` (в 26.11 помечен `broken = true`).

## Принятые решения
- `home-manager` и `plasma-manager` удалены из основной конфигурации; ассоциации браузера перенесены в `xdg.mime.defaultApplications`.
- В конфигурации `hyprland/` `rofi-wayland` заменён на `rofi` (слито в nixpkgs), добавлен `xdg/menus/applications.menu` из `plasma-workspace` для работы Dolphin вне Plasma, `gtk2` убран из `FixFHS.nix` для совместимости с `nixos-26.11`.
- Программы из пользовательских dotfiles `Linux-cofiguration`, отсутствующие в `nixpkgs`: `materialgram`, `vscodium`, `g4music` работают через Flatpak; `antigravity` — через `FixFHS.nix`; `helium` и `legacy-launcher` требуют отдельного источника (AppImage / flake / overlay).
