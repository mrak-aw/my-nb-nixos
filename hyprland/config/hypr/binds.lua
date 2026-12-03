local mainMod = "META"
local shotDir = string.format("%s/Pictures/Screenshots", os.getenv("HOME"))

-- WINDOW RESIZE
local function toggle_and_resize(scale_w, scale_h)
    return function()
        hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
        local mon = hl.get_active_monitor()
        local w = math.floor(mon.width  / mon.scale * scale_w)
        local h = math.floor(mon.height / mon.scale * scale_h)
        hl.dispatch(hl.dsp.window.resize({ x = w, y = h, relative = false }))
    end
end

-- WINDOWS
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + W", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + E", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.window.fullscreen({ mode = "maximized",  action = "toggle" }))

hl.bind(mainMod .. " + SHIFT + W", toggle_and_resize(0.60, 0.65))
hl.bind(mainMod .. " + CTRL + W",  toggle_and_resize(0.35, 0.85))

hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

hl.bind(" ALT  + Tab",         hl.dsp.window.cycle_next({ next = true }))
hl.bind(" ALT  + SHIFT + Tab", hl.dsp.window.cycle_next({ next = false }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind(mainMod .. " + mouse:274", hl.dsp.window.close(),  { mouse = true })

-- INPUT
hl.bind(mainMod .. " + CTRL + H", hl.dsp.send_shortcut({ mods = "", key = "BackSpace" }), { repeating = true })
hl.bind("ALT + H", hl.dsp.send_shortcut({ mods = "", key = "BackSpace" }), { repeating = true })

-- APPLICATIONS
hl.bind("CTRL + ALT + T",          hl.dsp.exec_cmd(apps.terminal))
hl.bind(mainMod .. " + C",         hl.dsp.exec_cmd(apps.terminal))
hl.bind(mainMod .. " + Return",    hl.dsp.exec_cmd(apps.terminal))
hl.bind(mainMod .. " + T",         hl.dsp.exec_cmd(apps.messenger))
hl.bind(mainMod .. " + B",         hl.dsp.exec_cmd(apps.browser0))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(apps.browser1))
hl.bind(mainMod .. " + F",         hl.dsp.exec_cmd(apps.fileManager))
hl.bind(mainMod .. " + SHIFT + G", hl.dsp.exec_cmd(apps.gamelauncher))
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd(apps.code))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd(apps.AIagent))
hl.bind(mainMod .. " + M",         hl.dsp.exec_cmd(apps.music))

-- SHELL
hl.bind("CTRL + ALT + ESCAPE", hl.dsp.exit())
hl.bind(mainMod .. " + D",         hl.dsp.exec_cmd(apps.menu))
hl.bind(mainMod .. " + N",         hl.dsp.exec_cmd("swaync-client --toggle-panel"))
hl.bind(mainMod .. " + L",         hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("systemctl suspend"))
hl.bind(mainMod .. " + J",         hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))
hl.bind(mainMod .. " + H",         hl.dsp.exec_cmd("pkill rofi || ~/.config/rofi/clipboard/start.sh"))
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd("pkill rofi || ~/.config/rofi/translate/start.sh"))
hl.bind(mainMod .. " + SHIFT + U", hl.dsp.exec_cmd("pkill rofi || ~/.config/rofi/resources/start.sh"))
hl.bind(mainMod .. " + grave",     hl.dsp.exec_cmd(apps.wallpaper))

-- WORKSPACES
hl.bind(mainMod .. " + Z",                  hl.dsp.focus({ workspace = "-1" }))
hl.bind(mainMod .. " + X",                  hl.dsp.focus({ workspace = "+1" }))
hl.bind(mainMod .. " + ALT + mouse_down",   hl.dsp.focus({ workspace = "-1" }))
hl.bind(mainMod .. " + ALT + mouse_up",     hl.dsp.focus({ workspace = "+1" }))

hl.bind(mainMod .. " + SHIFT + Z",          hl.dsp.window.move({ workspace = "-1" }))
hl.bind(mainMod .. " + SHIFT + X",          hl.dsp.window.move({ workspace = "+1" }))
hl.bind(mainMod .. " + SHIFT + mouse_down", hl.dsp.window.move({ workspace = "+1" }))
hl.bind(mainMod .. " + SHIFT + mouse_up",   hl.dsp.window.move({ workspace = "-1" }))

for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- ZOOM
local function adjust_zoom(delta)
    local current = hl.get_config("cursor:zoom_factor") or 1.0
    local target = math.max(1.0, math.min(7.0, current + delta))
    hl.config({ cursor = { zoom_factor = target } })
end

hl.bind(mainMod .. " + A", function() hl.config({ cursor = { zoom_factor = 1.0 } }) end)
hl.bind(mainMod .. " + S", function() adjust_zoom(1.0) end)
hl.bind(mainMod .. " + mouse_down", function() adjust_zoom(-7.0) end)
hl.bind(mainMod .. "  + mouse_up",  function() adjust_zoom(1.0) end)

-- SCREENSHOTS
hl.bind("Print",                  hl.dsp.exec_cmd("hyprshot -m output -o " .. shotDir))
hl.bind(mainMod .. " + ALT + S",  hl.dsp.exec_cmd("hyprshot -m output -o " .. shotDir))
hl.bind(mainMod .. " + Print",    hl.dsp.exec_cmd("hyprshot -m window -o " .. shotDir))
hl.bind(mainMod .. " + CTRL + S", hl.dsp.exec_cmd("hyprshot -m window -o " .. shotDir))

hl.bind(
    mainMod .. " + SHIFT + S",
    hl.dsp.exec_cmd("bash -c 'hyprshot -m region --raw | tee >(wl-copy -t image/png) | swappy -f -'")
)

-- MEDIA
local audio = {
    raise = "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+",
    lower = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-",
    mute  = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle",
    mic   = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle",
}

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(audio.raise), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(audio.lower), { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd(audio.mute),  { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd(audio.mic),   { locked = true, repeating = true })

hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- PERFORMANCE MODE
local perf_saved = nil

local function toggle_performance_mode()
    if perf_saved == nil then
        perf_saved = {
            animations = hl.get_config("animations:enabled"),
            rounding   = hl.get_config("decoration:rounding"),
            blur       = hl.get_config("decoration:blur:enabled"),
            shadow     = hl.get_config("decoration:shadow:enabled"),
        }
        hl.config({
            animations = { enabled = false },
            decoration = {
                rounding = 0,
                blur     = { enabled = false },
                shadow   = { enabled = false },
            },
        })
    else
        hl.config({
            animations = { enabled = perf_saved.animations },
            decoration = {
                rounding = perf_saved.rounding,
                blur     = { enabled = perf_saved.blur },
                shadow   = { enabled = perf_saved.shadow },
            },
        })
        perf_saved = nil
    end
end

hl.bind(mainMod .. " + G", toggle_performance_mode)
