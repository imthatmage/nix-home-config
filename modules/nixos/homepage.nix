{ ... }:

let
  host = "192.168.0.16";
  port = 8082;
in
{
  services.homepage-dashboard = {
    enable = true;
    openFirewall = true;
    listenPort = port;

    # Homepage validates the Host header; allow LAN access.
    allowedHosts = "${host}:${toString port},localhost:${toString port},127.0.0.1:${toString port}";

    settings = {
      title = "nix-home";
      headerStyle = "clean";
    };

    widgets = [
      {
        resources = {
          cpu = true;
          memory = true;
          disk = "/tank";
        };
      }
      {
        search = {
          provider = "duckduckgo";
          target = "_blank";
        };
      }
    ];

    services = [
      {
        "Media" = [
          {
            "Jellyfin" = {
              href = "http://${host}:8096";
              icon = "jellyfin.png";
              description = "Media server";
            };
          }
          {
            "qBittorrent" = {
              href = "http://${host}:8080";
              icon = "qbittorrent.png";
              description = "Torrent client";
            };
          }
        ];
      }
      {
        "Management" = [
          {
            "Sonarr" = {
              href = "http://${host}:8989";
              icon = "sonarr.png";
              description = "TV shows";
            };
          }
          {
            "Radarr" = {
              href = "http://${host}:7878";
              icon = "radarr.png";
              description = "Movies";
            };
          }
          {
            "Prowlarr" = {
              href = "http://${host}:9696";
              icon = "prowlarr.png";
              description = "Indexers";
            };
          }
          {
            "Bazarr" = {
              href = "http://${host}:6767";
              icon = "bazarr.png";
              description = "Subtitles";
            };
          }
        ];
      }
    ];
  };
}
