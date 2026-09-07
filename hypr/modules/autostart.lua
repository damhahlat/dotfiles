local function start_if_installed(binary, command)
    hl.exec_cmd("command -v " .. binary .. " >/dev/null 2>&1 && " .. (command or binary))
end

-- Start optional desktop services without producing errors when one is absent.
hl.on("hyprland.start", function()
    start_if_installed("hyprpolkitagent")
    start_if_installed("awww-daemon", "awww-daemon --quiet")
    start_if_installed("waybar")
    start_if_installed("mako")
    start_if_installed("hyprsunset")
end)
