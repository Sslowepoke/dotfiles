local mainMod = "SUPER"
local noctCall = "noctalia msg "
local launchPrefix = "uwsm app -- " -- if you are not using UWSM, make this empty (e.g. "")
local altMod = "ALT"

---------------------------
---- WINDOW MANAGEMENT ----
---------------------------

-- Window manipulation
hl.bind(mainMod .. " + Escape",      hl.dsp.exec_cmd("hyprctl kill"))
hl.bind(altMod .. " + Q",           hl.dsp.window.close())
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + D",           hl.dsp.window.fullscreen({ mode = 1 }))
hl.bind(mainMod .. " + F",           hl.dsp.window.fullscreen())

hl.bind(mainMod .. " + M", function()
    local layout = hl.get_config("general.layout")

    hl.config({
        general = {
            layout = layout == "monocle" and "dwindle" or "monocle"
        }
    })
end)

-- Change focus
hl.bind(mainMod .. " + h",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + k",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + j",  hl.dsp.focus({ direction = "down" }))
hl.bind(altMod .. " + Tab",   hl.dsp.exec_cmd(noctCall .. "window-switcher"))
hl.bind(mainMod .. " + Tab", hl.dsp.window.cycle_next({ tiled = true }))
hl.bind(
    mainMod .. " + SHIFT + Tab",
    hl.dsp.window.cycle_next({
        tiled = true,
        prev = true,
    })
)

-- Move active window around workspaces & monitors
hl.bind(mainMod .. " + SHIFT + k",                   hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + l",                hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + h",                 hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + j",                 hl.dsp.window.move({ direction = "d" }))

hl.bind(mainMod .. " + SHIFT + 1",                    hl.dsp.window.move({ workspace = "1" }))
hl.bind(mainMod .. " + SHIFT + 2",                    hl.dsp.window.move({ workspace = "2" }))
hl.bind(mainMod .. " + SHIFT + 3",                    hl.dsp.window.move({ workspace = "3" }))
hl.bind(mainMod .. " + SHIFT + 4",                    hl.dsp.window.move({ workspace = "4" }))
hl.bind(mainMod .. " + SHIFT + 5",                    hl.dsp.window.move({ workspace = "5" }))
hl.bind(mainMod .. " + SHIFT + 6",                    hl.dsp.window.move({ workspace = "6" }))
hl.bind(mainMod .. " + SHIFT + 7",                    hl.dsp.window.move({ workspace = "7" }))
hl.bind(mainMod .. " + SHIFT + 8",                    hl.dsp.window.move({ workspace = "8" }))
hl.bind(mainMod .. " + SHIFT + 9",                    hl.dsp.window.move({ workspace = "9" }))
hl.bind(mainMod .. " + SHIFT + 0",                    hl.dsp.window.move({ workspace = "10" }))

hl.bind(mainMod .. " + ALT + 1",                    hl.dsp.window.move({ monitor = MONITOR1 }))
hl.bind(mainMod .. " + ALT + 2",                    hl.dsp.window.move({ monitor = MONITOR2 }))
hl.bind(mainMod .. " + ALT + 3",                    hl.dsp.window.move({ monitor = MONITOR3 }))

-- for i = 1, NUM_WPM do
--     local key = i % 10
--     hl.bind(mainMod .. " + SHIFT + CONTROL + " .. key, hl.dsp.window.move({ workspace = "m~" .. i }))
-- end

-- Move & Resize with mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())

------------------
---- LAUNCHER ----
------------------

hl.bind(mainMod .. " + Return",     hl.dsp.exec_cmd(launchPrefix .. TERMINAL))
hl.bind(mainMod .. " + N",     hl.dsp.exec_cmd(launchPrefix .. TERMINAL .. " nvim -c Oil"))
hl.bind(mainMod .. " + E",          hl.dsp.exec_cmd(launchPrefix .. FILE_MANAGER .. " --new-window"))
-- hl.bind(mainMod .. " + T",          hl.dsp.exec_cmd(launchPrefix .. EDITOR))
-- hl.bind(mainMod .. " + C",          hl.dsp.exec_cmd(launchPrefix .. CALCULATOR))
hl.bind("XF86Calculator",           hl.dsp.exec_cmd(launchPrefix .. CALCULATOR))
hl.bind(mainMod .. " + W",          hl.dsp.exec_cmd(launchPrefix .. BROWSER))
hl.bind("CONTROL + SHIFT + Escape", hl.dsp.exec_cmd(launchPrefix .. TERMINAL .. " -e btop"))
hl.bind(mainMod .. " + comma",          hl.dsp.exec_cmd(noctCall .. "settings-toggle"))
hl.bind(mainMod .. " + period",          hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center"))
hl.bind(altMod .. " + Space",      hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher"))
-- hl.bind(mainMod .. " + period",     hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher /emo"))
hl.bind(mainMod .. " + SHIFT + L",          hl.dsp.exec_cmd(noctCall .. "session lock"))
hl.bind(mainMod .. " + ALT + C",    hl.dsp.exec_cmd(noctCall .. "panel-toggle session"))
hl.bind(mainMod .. " + P",    hl.dsp.exec_cmd("nwg-displays"))

---------------------------
---- HARDWARE CONTROLS ----
---------------------------

-- Audio
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(noctCall .. "volume-up"),   { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(noctCall .. "volume-down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd(noctCall .. "volume-mute"), { locked = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd(noctCall .. "mic-mute"),    { locked = true })

-- Media
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd(noctCall .. "media toggle"),   { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(noctCall .. "media toggle"),   { locked = true })
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd(noctCall .. "media next"),     { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd(noctCall .. "media previous"), { locked = true })

-- Brightness
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(noctCall .. "brightness-up"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(noctCall .. "brightness-down"), { locked = true, repeating = true })

-------------------
---- UTILITIES ----
-------------------

-- Screen Capture
-- hl.bind(mainMod .. " + P",     hl.dsp.exec_cmd("hyprpicker -a -n"))
hl.bind("Print",               hl.dsp.exec_cmd(noctCall .. "screenshot-region"))
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(noctCall .. "screenshot-fullscreen"))

-- Theming and Wallpaper
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(noctCall .. "panel-toggle wallpaper"))

-- Clipboard
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(noctCall .. "panel-toggle clipboard"))

-- Notifications
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center notifications"))

-------------------------------
---- WORKSPACES & MONITORS ----
-------------------------------

-- Focus on monitors
hl.bind(mainMod .. "+ SHIFT + Z", hl.dsp.focus({ monitor = MONITOR1 }))
hl.bind(mainMod .. "+ SHIFT + X", hl.dsp.focus({ monitor = MONITOR2 }))
hl.bind(mainMod .. "+ SHIFT + C", hl.dsp.focus({ monitor = MONITOR3 }))

-- Focus on workspace number
-- Absolute
for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
end


-- Special workspace (scratchpad)
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special" }))
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special())

-- Toggle Hyprland shortcut passthrough.
-- MainMod + F12 enters passthrough mode.
hl.bind(mainMod .. " + F12", hl.dsp.submap("passthrough"))

hl.define_submap("passthrough", function()
    -- The only Hyprland shortcut that remains active.
    hl.bind(mainMod .. " + F12", hl.dsp.submap("reset"))
end)
