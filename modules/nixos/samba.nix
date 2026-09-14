{ ... }:

{
  # SMB file share on the LAN (guest, read-write).
  services.samba = {
    enable = true;
    openFirewall = true; # no-op while firewall is disabled, but future-proof

    settings = {
      global = {
        "workgroup" = "WORKGROUP";
        "server string" = "nix-home";
        "netbios name" = "nix-home";
        "security" = "user";
        "map to guest" = "Bad User";
        "guest account" = "nobody";
        "server min protocol" = "SMB2";

        # macOS / Finder compatibility (vfs_fruit).
        "vfs objects" = "catia fruit streams_xattr";
        "fruit:metadata" = "stream";
        "fruit:model" = "MacSamba";
        "fruit:posix_rename" = "yes";
        "fruit:veto_appledouble" = "no";
        "fruit:nfs_aces" = "no";
        "fruit:delete_empty_adfiles" = "yes";
      };

      storage = {
        "path" = "/tank/share";
        "browseable" = "yes";
        "read only" = "no";
        "guest ok" = "yes";
        "guest only" = "yes";
        "create mask" = "0664";
        "directory mask" = "0775";
        "force user" = "nurmalm";
        "force group" = "users";
      };
    };
  };

  # WS-Discovery so modern Windows shows the server in "Network".
  services.samba-wsdd = {
    enable = true;
    openFirewall = true;
  };
}
