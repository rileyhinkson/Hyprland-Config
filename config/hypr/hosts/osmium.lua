-- Desktop PC: ASUS VG249Q1A in the middle, two MSI MP2412s in portrait on either side

-- Monitors are matched by EDID description, not connector name: connector names
-- change when the kernel enumerates the GPUs in a different order (card1 vs card2).
local LEFT   = "desc:Microstep MSI MP2412 BA9H414100653"
local MIDDLE = "desc:ASUSTek COMPUTER INC ASUS VG249Q1A R4LMQS032818"
local RIGHT  = "desc:Microstep MSI MP2412 BA9H414201081"

-- Layout copied from KDE (~/.config/kwinoutputconfig.json), connectors checked against EDID
-- Left: MSI MP2412, portrait
hl.monitor({
    output    = LEFT,
    mode      = "1920x1080@100",
    position  = "0x0",
    scale     = 1,
    transform = 3,
})
-- Middle: ASUS VG249Q1A
hl.monitor({
    output   = MIDDLE,
    mode     = "1920x1080@143.85",
    position = "1080x668",
    scale    = 1,
})
-- Right: MSI MP2412, portrait
hl.monitor({
    output    = RIGHT,
    mode      = "1920x1080@100",
    position  = "3000x0",
    scale     = 1,
    transform = 1,
})

-- Keep each monitor's workspaces on that monitor (see monitorWorkspace in
-- hyprland.lua): left 1-10, middle 11-20, right 21-30. Each starts on its first.
for i, output in ipairs({ LEFT, MIDDLE, RIGHT }) do
    for n = 1, 10 do
        hl.workspace_rule({
            workspace = tostring((i - 1) * 10 + n),
            monitor   = output,
            default   = n == 1 or nil,
        })
    end
end

-- Open Steam games on the middle (primary) monitor, whichever monitor is focused.
-- steam_app_N covers Proton games; native Linux games each need their class listed.
hl.window_rule({
    name    = "games-on-primary",
    match   = { class = "^(steam_app_\\d+|tf_linux64|hl2_linux|cs2|gamescope)$" },
    monitor = MIDDLE,
})
