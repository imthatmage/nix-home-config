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
  };

  # Future-proof: sync ports for when the firewall is ever enabled
  # (no-op while it stays disabled).
  networking.firewall.allowedTCPPorts = [ 22000 ];
  networking.firewall.allowedUDPPorts = [ 21027 22000 ];
}
