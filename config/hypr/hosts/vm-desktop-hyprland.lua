-- NixOS VirtualBox VM (nixos-config, hosts/vm, Hyprland profile).
-- VirtualBox's virtual display is "Virtual-1"; let it pick its preferred mode.
hl.monitor({
    output   = "Virtual-1",
    mode     = "preferred",
    position = "0x0",
    scale    = 1,
})
