
hl.on("hyprland.start", function ()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("hyprctl setcursor Bibata-Modern-Classic 25")
    hl.exec_cmd("noctalia")
    hl.exec_cmd("swaybg -i ~/Pictures/Wallpapers/purpled-night.jpg -m fill")
    hl.exec_cmd("xhost +SI:localuser:root")
end)
