{ config, pkgs, lib, ... }:

let
  # Shared group so Jellyfin + *arr + qBittorrent can read/write the same
  # media tree (hardlinks and atomic moves require a single dataset).
  mediaGroup = "media";
  mediaRoot = "/tank/media";
in
{
  users.groups.${mediaGroup} = { };

  ############################################################
  # Storage layout (dataset tank/media is created manually).
  # setgid (2) makes new files inherit the shared group.
  ############################################################
  systemd.tmpfiles.rules = [
    "d ${mediaRoot}                 0775 root         ${mediaGroup} -"
    "d ${mediaRoot}/torrents        2775 qbittorrent  ${mediaGroup} -"
    "d ${mediaRoot}/library         2775 root         ${mediaGroup} -"
    "d ${mediaRoot}/library/movies  2775 radarr       ${mediaGroup} -"
    "d ${mediaRoot}/library/tv      2775 sonarr       ${mediaGroup} -"
  ];

  ############################################################
  # Jellyfin (media server) with Intel QuickSync/VAAPI transcode.
  ############################################################
  services.jellyfin = {
    enable = true;
    openFirewall = true;
    group = mediaGroup;
    hardwareAcceleration = {
      enable = true;
      type = "vaapi";
      device = "/dev/dri/renderD128";
    };
  };
  # Access to the iGPU render node for hardware transcoding.
  users.users.jellyfin.extraGroups = [ "render" "video" ];

  ############################################################
  # *arr stack.
  ############################################################
  services.sonarr = {
    enable = true;
    openFirewall = true;
    group = mediaGroup;
  };

  services.radarr = {
    enable = true;
    openFirewall = true;
    group = mediaGroup;
  };

  services.bazarr = {
    enable = true;
    openFirewall = true;
    group = mediaGroup;
  };

  # Prowlarr runs under DynamicUser (no file access needed).
  services.prowlarr = {
    enable = true;
    openFirewall = true;
  };

  ############################################################
  # qBittorrent (headless, WebUI on :8080).
  ############################################################
  services.qbittorrent = {
    enable = true;
    openFirewall = true;
    group = mediaGroup;
    webuiPort = 8080;
    serverConfig = {
      LegalNotice.Accepted = true;
    };
  };

  # Keep group-writable bits so all media services can manage files.
  systemd.services.sonarr.serviceConfig.UMask = lib.mkForce "0002";
  systemd.services.radarr.serviceConfig.UMask = lib.mkForce "0002";
  systemd.services.bazarr.serviceConfig.UMask = lib.mkForce "0002";
  systemd.services.qbittorrent.serviceConfig.UMask = lib.mkForce "0002";
}
