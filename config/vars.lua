local home = os.getenv("HOME")

return {
    mainMod = "SUPER",
    terminal = "kitty",
    fileManager = "dolphin",
    browser = "zen-browser",
    home = home,
    menu = home .. "/.config/hypr/scripts/rofi_launcher.sh",
}
