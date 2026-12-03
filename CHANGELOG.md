# Changelog

## 2026-12-03 19:45
- Создана автономная директория `hyprland/` (`flake.nix`, `configuration.nix`, `FixFHS.nix`) под Hyprland на канале `nixos-26.11`.
- Сохранена системная обвязка из корневой конфигурации (`linuxPackages_zen`, Intel VA-API, `ddcutil`, `throne`, `libvirtd`, `flatpak`, `pipewire`, `zramSwap`, `earlyoom`, `FixFHS.nix` без `gtk2`).
- Добавлена Wayland/Hyprland-обвязка и пакеты под dotfiles из `Linux-cofiguration` (`programs.hyprland` с `withUWSM`, SDDM Wayland, `polkit_gnome` user service, `nm-applet`, `blueman`, `gvfs`, `udisks2`, `upower`, `power-profiles-daemon`, `qt.platformTheme = "qt5ct"`, `foot`, `rofi`, `waybar`, `awww`, `matugen`, `hypridle`, `hyprlock`, `hyprcursor`, `wl-clipboard`, `cliphist`, `mako`, `grim`, `slurp`, `brightnessctl`, `playerctl`, `pavucontrol`, `nwg-look`, стек `kdePackages.dolphin` и `applications.menu`).
- Создан `memory-project.md` для фиксации структуры и решений проекта.
