panels().forEach(function (p) { p.remove(); });

var panel = new Panel;
panel.location = "bottom";
panel.height = 44;
panel.floating = false;

panel.addWidget("org.kde.plasma.kickoff");                      // app launcher (Meow Key opens this)
var tasks = panel.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("launchers", [
  "applications:firefox-esr.desktop",
  "applications:mullvad-vpn.desktop",
  "applications:claude.desktop"
]);
panel.addWidget("org.kde.plasma.marginsseparator");
panel.addWidget("org.kde.plasma.systemtray");                   // volume + network live here
panel.addWidget("org.kde.plasma.digitalclock");                 // time

desktops().forEach(function (d) {
  d.wallpaperPlugin = "org.kde.image";
  d.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
  d.writeConfig("Image", "file:///usr/share/backgrounds/marsey/marsey-wallpaper.png");
  d.writeConfig("FillMode", "2");
});
