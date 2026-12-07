-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
 hl.on("hyprland.start", function () 

   --Apps

   hl.exec_cmd("waybar & hyprpaper")

   --Themes
   
   hl.exec_cmd("hyprctl setcursor GoogleDot-Black 20")
   hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")
   hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme 'back-in-black-theme'")
   hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

   --Clipboard

   hl.exec_cmd("wl-paste --type text --watch cliphist store")
   hl.exec_cmd("wl-paste --type image --watch cliphist store")

   --Graphics

   hl.exec_cmd("dbus-update-activation-environment --all")
   hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
   hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")

 end)
