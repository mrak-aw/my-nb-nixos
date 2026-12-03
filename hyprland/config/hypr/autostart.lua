-- USER AUTOSTART
local user_cmds = {
    "awww-daemon",
    "throne",
    "waybar",
    "nm-applet",
}

-- SYSTEM AUTOSTART
local system_cmds = {
    "swaync",
    "hypridle",
    "wl-paste --type text --watch cliphist store",
    "wl-paste --type image --watch cliphist store",
    "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=Hyprland QT_QPA_PLATFORMTHEME=qt5ct XDG_MENU_PREFIX=plasma-",
}

hl.on("hyprland.start", function()
    -- User commands
    for _, cmd in ipairs(user_cmds) do
        hl.exec_cmd(cmd)
    end

    -- System commands
    for _, cmd in ipairs(system_cmds) do
        hl.exec_cmd(cmd)
    end
end)
