
hl.on("hyprland.start", function ()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Classic 25")
    hl.exec_cmd("noctalia")
    hl.exec_cmd("swaybg -i ~/Pictures/Wallpapers_Catppuccin/purpled-night.png -m fill")
    hl.exec_cmd("xhost +SI:localuser:root")
end)
