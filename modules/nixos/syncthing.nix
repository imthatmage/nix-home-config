{ ... }:

{
  # Syncthing: continuous file sync with laptop / phone.
  services.syncthing = {
    enable = true;

    # Run as the main user so synced folders can be written into
    # /tank/share (and become visible over Samba as a bonus).
    user = "nurmalm";
    group = "users";
    dataDir = "/home/nurmalm/.local/share/syncthing"; # config + index db (on SSD)

    # Web UI reachable from the LAN.
    guiAddress = "0.0.0.0:8384";

    # Manage devices/folders from the Web UI: the module default (true)
    # wipes anything added via GUI on every rebuild.
    overrideDevices = false;
    overrideFolders = false;

    # No-op while the firewall is disabled, but future-proof.
    openFirewall = true;
  };
}
