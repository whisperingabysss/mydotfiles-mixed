-- ~/.config/hypr/hyprland.lua
-- Converted from hyprland.conf for Hyprland 0.55+
-- Ref: https://wiki.hypr.land/Configuring/Start/

------------------
---- MONITORS ----
------------------
hl.monitor({
    output = "DP-2",
    mode = "highrr",   -- highest refresh rate, highest quality
    position = "0x0",
    scale = 1,
})

hl.monitor({
    output = "second-monitor",
    mode = "1920x1080@60",
    position = "1920x0",
    scale = 1,
})

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("NVD_BACKEND", "direct")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")

-- Hyprcursor
hl.env("HYPRCURSOR_THEME", "")
hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "21")
hl.env("GTK_CURSOR_THEME", "Bibata-Modern-Classic")

-------------------
---- AUTOSTART ----
-------------------
hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    hl.exec_cmd("hyprpaper")
    -- Quickshell: ~/.config/quickshell/shell.qml is the 'default' config, so it
    -- is started with no -c flag (that dir holds shell.qml, so quickshell ignores
    -- subdirectories). shell.qml loads Bar / Launcher / Clipboard / Notification /
    -- WallpaperPicker / DesktopWidgets, so one process covers the whole bar.
    hl.exec_cmd("qs -d")
    hl.exec_cmd("sh -c 'sleep 5; exec udiskie --automount --no-notify'") -- wait for the polkit agent, else the first mounts are refused
    hl.exec_cmd("hypridle")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("wl-clip-persist --clipboard regular")
end)

-----------------------
---- LOOK AND FEEL ----
-----------------------
hl.config({
    input = {
        kb_layout = "us,ir",
        kb_options = "grp:alt_shift_toggle",
        follow_mouse = true,
        repeat_rate = 50,
        repeat_delay = 300,
        touchpad = {
            natural_scroll = true, -- no touchpad, kept from original anyway
        },
    },

    general = {
        gaps_in = 8,
        gaps_out = 2,
        border_size = 2,
        col = {
            active_border = "rgba(d0d0d0cc)",
            inactive_border = "rgba(00000033)",
        },
        layout = "dwindle",
        -- keep this on, it's for games! less latency and jitter in games
        allow_tearing = true,
    },

    dwindle = {
        preserve_split = true,
        smart_split = false,
        smart_resizing = true,
    },

    xwayland = {
        enabled = true,
    },

    decoration = {
        rounding = 15,
        fullscreen_opacity = 1.0,
        blur = {
            enabled = true,
            ignore_opacity = true,
            size = 6,
            passes = 2,
            popups = true,
        },
        shadow = {
            enabled = true,
            range = 20,
            render_power = 4,
            color = "rgba(00000055)",
        },
    },

    animations = {
        enabled = true,
    },

    binds = {
        allow_workspace_cycles = true,
    },

    misc = {
        vrr = 2,
        focus_on_activate = true,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
    },

    debug = {
        damage_tracking = true,
        vfr = true,
    },
})

-- Curves
hl.curve("expressiveFastSpatial",    { type = "bezier", points = { {0.42, 1.67}, {0.21, 0.90} } })
hl.curve("expressiveSlowSpatial",    { type = "bezier", points = { {0.39, 1.29}, {0.35, 0.98} } })
hl.curve("expressiveDefaultSpatial", { type = "bezier", points = { {0.38, 1.21}, {0.22, 1.00} } })
hl.curve("emphasizedDecel",          { type = "bezier", points = { {0.05, 0.7},  {0.2, 1} } })
hl.curve("emphasizedAccel",          { type = "bezier", points = { {0.3, 0},    {0.8, 0.15} } })
hl.curve("standardDecel",            { type = "bezier", points = { {0, 0},      {0, 1} } })
hl.curve("menu_decel",               { type = "bezier", points = { {0.1, 1},    {0, 1} } })
hl.curve("overshoot",                { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.1} } })
hl.curve("menu_accel",               { type = "bezier", points = { {0.52, 0.03},{0.72, 0.08} } })
hl.curve("stall",                    { type = "bezier", points = { {1, -0.1},   {0.7, 0.85} } })

-- Windows
hl.animation({ leaf = "windowsIn",  enabled = true, speed = 5,   bezier = "emphasizedDecel", style = "popin 80%" })
hl.animation({ leaf = "fadeIn",     enabled = true, speed = 3,   bezier = "emphasizedDecel" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2,   bezier = "emphasizedDecel", style = "popin 90%" })
hl.animation({ leaf = "fadeOut",    enabled = true, speed = 2,   bezier = "emphasizedDecel" })
hl.animation({ leaf = "fade",       enabled = true, speed = 1.8, bezier = "emphasizedDecel" })
hl.animation({ leaf = "windows",    enabled = true, speed = 5,   bezier = "emphasizedDecel", style = "slide" }) -- windowsMove
hl.animation({ leaf = "border",     enabled = true, speed = 10,  bezier = "emphasizedDecel" })

-- Layers
hl.animation({ leaf = "layersIn",  enabled = true, speed = 5, bezier = "emphasizedDecel", style = "popin 80%" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 4, bezier = "menu_accel",       style = "popin 80%" })

-- Fade
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 5, bezier = "menu_decel" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 5, bezier = "stall" })

-- Workspaces
hl.animation({ leaf = "workspaces", enabled = true, speed = 7, bezier = "menu_decel", style = "slide" })

-- Special workspace
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 2.8, bezier = "emphasizedDecel", style = "slidevert" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 1.2, bezier = "emphasizedAccel", style = "slidevert" })

-----------------------
---- WINDOW RULES -----
-----------------------
hl.window_rule({ name = "kitty-floating",        match = { class = "kitty" },              opacity = "0.8 0.6", float = true, center = true, size = "1000 620" })
hl.window_rule({ name = "opacity-spotify",       match = { class = "Spotify" },            opacity = "0.7 0.6" })
hl.window_rule({ name = "opacity-discord",       match = { class = "discord" },            opacity = "0.8 0.7" })
hl.window_rule({ name = "opacity-steam",         match = { class = "steam" },              opacity = "0.8 0.7" })
hl.window_rule({ name = "opacity-codium",        match = { class = "codium" },             opacity = "0.8 0.6" })
hl.window_rule({ name = "dolphin-floating",      match = { class = "org.kde.dolphin" },    opacity = "0.8 0.7", float = true, center = true, size = "1100 700" })
hl.window_rule({ name = "opacity-ts3",           match = { class = "TeamSpeak 3" },        opacity = "0.8 0.5" })
hl.window_rule({ name = "opacity-element",       match = { class = "Element" },            opacity = "0.8 0.6" })
hl.window_rule({ name = "opacity-firefox",       match = { class = "firefox" },            opacity = "0.92 0.9" })
hl.window_rule({ name = "opacity-antigravity",   match = { class = "antigravity" },        opacity = "0.92 0.9" })
hl.window_rule({ name = "dystopia-glass",        match = { class = "dystopia" },           opacity = "0.94 0.88" })

hl.window_rule({ name = "suppress-maximize",     match = { class = ".*" }, suppress_event = "maximize" })
hl.window_rule({ name = "idle-inhibit-fs",       match = { class = ".*" }, idle_inhibit = "fullscreen" })
hl.window_rule({ name = "opaque-fullscreen",     match = { fullscreen = true }, opacity = "1.0 override 1.0 override" })
hl.window_rule({ name = "tearing-games",         match = { class = "^(steam_app_.*|gamescope|cs2|dota2|.*\\.exe)$" }, immediate = true })
hl.window_rule({ name = "float-portal-gtk",      match = { class = "xdg-desktop-portal-gtk" }, float = true, center = true, size = "1000 650" })
hl.window_rule({ name = "float-polkit",          match = { class = "org.kde.polkit-kde-authentication-agent-1" }, float = true, center = true })
hl.window_rule({ name = "float-dialogs",         match = { title = "^(Open File|Open Folder|Save As|Save File|Choose Files|Select a File|File Upload|Confirm to replace files|File Operation Progress).*$" }, float = true, center = true })
hl.window_rule({ name = "pip-window",            match = { title = "^(Picture-in-Picture|Picture in picture)$" }, float = true, pin = true, keep_aspect_ratio = true, opacity = "1.0 override 1.0 override" })
hl.window_rule({ name = "silent-move-fade",      match = { tag = "moving-ws" }, opacity = "0.0 override 0.0 override", no_shadow = true, no_blur = true })
---------------------
---- KEYBINDINGS ----
---------------------
local mainMod = "SUPER"
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
-- NOTE: "fullscreen" dispatcher name wasn't shown in the official example config so hopefully 
-- this works
-- Update : IT DOES yippie 
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mainMod .. " + Space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("dolphin"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("qs ipc call launcher toggle"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd('sh -c \'g=$(slurp) || exit; mkdir -p "$HOME/Pictures/Screenshots"; grim -g "$g" - | tee "$HOME/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png" | wl-copy\''))
hl.bind(mainMod .. " + CTRL + S", hl.dsp.exec_cmd('sh -c \'mkdir -p "$HOME/Pictures/Screenshots"; grim - | tee "$HOME/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png" | wl-copy\''))
hl.bind(mainMod .. " + ALT + S", hl.dsp.exec_cmd('sh -c \'g=$(slurp) || exit; mkdir -p "$HOME/Pictures/Screenshots"; grim -g "$g" - | satty --filename - --output-filename "$HOME/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png" --copy-command wl-copy\''))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("quickshell -p ~/.config/quickshell/Lock.qml"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.window.pin())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + Tab", hl.dsp.focus({ workspace = "previous" }))
hl.bind(mainMod .. " + G", hl.dsp.group.toggle())
hl.bind(mainMod .. " + bracketright", hl.dsp.group.next())
hl.bind(mainMod .. " + bracketleft", hl.dsp.group.prev())
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd("qs ipc call clipboard toggle"))
-- Wallpaper toggle 
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("bash wall"))

-- Quickshell bar toggle
hl.bind(mainMod .. " + ESCAPE", hl.dsp.exec_cmd("pkill -x qs || pkill -x quickshell || qs -d"))

-- Move focus with vim keys
hl.bind(mainMod .. " + ALT + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + ALT + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + ALT + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + ALT + L", hl.dsp.focus({ direction = "right" }))

hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))

hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.swap({ direction = "down" }))
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.swap({ direction = "right" }))

-- Audio binds
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("playerctl -p spotify play-pause"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("playerctl -p spotify next"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("playerctl -p spotify previous"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })

-- Second monitor virtual toggle 
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("~/.local/bin/toggle-second-monitor"))
-- Workspace binds
local moving_windows = {}
local function silent_move_animated(target)
    local win = hl.get_active_window()
    if not win then return end
    local cur = hl.get_active_workspace()
    if cur and cur.id == target then return end
    local addr = win.address
    if not addr or moving_windows[addr] then return end
    moving_windows[addr] = true

    local was_floating = win.floating
    local old_fs = win.fullscreen or 0
    local at = win.at
    local sz = win.size
    local x = at and (at.x or at[1]) or 0
    local y = at and (at.y or at[2]) or 0
    local w = sz and (sz.x or sz[1]) or 800
    local h = sz and (sz.y or sz[2]) or 600
    local dir = (cur and cur.id and target < cur.id) and -1 or 1

    if old_fs > 0 then
        hl.dispatch(hl.dsp.window.fullscreen({ action = "unset", window = win }))
    end
    hl.dispatch(hl.dsp.window.tag({ tag = "+moving-ws", window = win }))
    if not was_floating then
        hl.dispatch(hl.dsp.window.float({ action = "set", window = win }))
        hl.dispatch(hl.dsp.window.resize({ x = w, y = h, window = win }))
    end
    hl.dispatch(hl.dsp.window.move({ x = x + dir * 320, y = y, window = win }))

    local sel = addr:match("^address:") and addr or (addr:match("^0x") and ("address:" .. addr) or ("address:0x" .. addr))
    hl.timer(function()
        local w2 = hl.get_window(sel)
        if w2 then
            hl.dispatch(hl.dsp.window.move({ workspace = target, follow = false, window = w2 }))
            if not was_floating then
                hl.dispatch(hl.dsp.window.float({ action = "unset", window = w2 }))
                if old_fs == 1 then
                    hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "set", window = w2 }))
                elseif old_fs == 2 then
                    hl.dispatch(hl.dsp.window.fullscreen({ mode = "fullscreen", action = "set", window = w2 }))
                end
            else
                hl.dispatch(hl.dsp.window.move({ x = x, y = y, window = w2 }))
            end
            hl.dispatch(hl.dsp.window.tag({ tag = "-moving-ws", window = w2 }))
        end
        moving_windows[addr] = nil
    end, { timeout = 145, type = "oneshot" })
end

for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, function()
        silent_move_animated(i)
    end)
end

-- Special workspace binds
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.window.move({ workspace = "special" }))
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.workspace.toggle_special())

-- Move/resize windows with mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(mainMod .. " + ALT + P", hl.dsp.submap("passthrough"))
hl.define_submap("passthrough", function()
    hl.bind(mainMod .. " + ALT + P", hl.dsp.submap("reset"))
end)
