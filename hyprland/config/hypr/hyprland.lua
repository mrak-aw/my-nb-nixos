-- MONITORS
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

-- DEFAULT APPS
apps = {
    terminal            = "foot",
    fileManager         = "dolphin",
    browser0            = "helium",
    browser1            = "librewolf",
    messenger           = "flatpak run io.github.kukuruzka165.materialgram",
    gamelauncher        = "legacy-launcher",
    code                = "flatpak run com.vscodium.codium",
    AIagent             = "~/Portables-Apps/Antigravity-x64/antigravity",
    music               = "flatpak run com.github.neithern.g4music",
    menu                = "pkill rofi || rofi -show drun",
    wallpaper           = "pkill rofi || ~/.config/rofi/wallpaper-switcher/start.sh",
}

-- MODULAR CONFIGS
require("colors")
require("rules")
require("binds")
require("autostart")

-- ENVIRONMENT VARIABLES
local envs = {
    LANG                 = "en_US.UTF-8",
    LC_MESSAGES          = "en_US.UTF-8",
    QT_QPA_PLATFORMTHEME = "qt5ct",
    XDG_MENU_PREFIX      = "plasma-",
    XCURSOR_THEME        = "Adwaita",
    XCURSOR_SIZE         = "24",
    HYPRCURSOR_SIZE      = "24",
    XDG_CURRENT_DESKTOP  = "Hyprland",
    XDG_SESSION_TYPE     = "wayland",
    XDG_SESSION_DESKTOP  = "Hyprland",
    MOZ_ENABLE_WAYLAND   = "1",
}

for k, v in pairs(envs) do
    hl.env(k, v)
end

-- LOOK AND FEEL
hl.config({
    general = {
        gaps_in          = 1,
        gaps_out         = 1,
        border_size      = 1,
        resize_on_border = false,
        allow_tearing    = false,
        layout           = "dwindle",
    },
    decoration = {
        rounding       = 6,
        rounding_power = 2,
        active_opacity = 1,
        shadow = {
            enabled      = true,
            range        = 20,
            offset       = { 0, 2 },
            render_power = 4,
            color        = "rgba(00000020)",
        },
        blur = {
            enabled  = false,
            size     = 3,
            passes   = 4,
            vibrancy = 0.1696,
        },
    },
    animations = { enabled = 1 },
    dwindle = {
        preserve_split = true,
        smart_split    = false,
        smart_resizing = false,
    },
    master = {
        new_status = "master",
    },
    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo   = false,
    },
    input = {
        kb_layout     = "us,ru,ua",
        kb_options    = "grp:caps_toggle",
        follow_mouse  = 1,
        sensitivity   = 0,
        touchpad      = { natural_scroll = false },
        scroll_method = "on_button_down",
        scroll_button = 274,
    },
    cursor = {
        no_warps   = true,
        zoom_rigid = false,
    },
})

-- BEZIERS & ANIMATIONS
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1} } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1} } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1} } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1} } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1} } })

hl.animation({ leaf = "global",        enabled = true, speed = 8.0,  bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 4.31, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 3.83, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 3.28, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.19, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.38, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.17, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 2.42, bezier = "quick" })

hl.animation({ leaf = "layers",        enabled = true, speed = 1.52, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 1.60, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 0.60, bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 0.72, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 0.56, bezier = "almostLinear" })

hl.animation({ leaf = "workspaces",    enabled = true, speed = 1.04, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 1.04, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.04, bezier = "almostLinear", style = "fade" })

-- GESTURES & DEVICES
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.device({ name = "epic-mouse-v1", sensitivity = -0.5 })
