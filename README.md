# NixOS Configuration — nix-home

Flake-based NixOS config for the  headless home/media server.
System-level only — no home-manager (servers do not need desktops).

## Structure



## Storage

| Mount | Layout |
|---|---|
|  | ext4 on 120G SSD, swap |
|  | ZFS mirror  (2x3TB, lz4, ashift=12) — media tree |
|  | ZFS dataset — Samba share + sync folders |

## Services

| Service | Port | Notes |
|---|---|---|
| sshd | :22 | key-only auth |
| Samba `storage` | :445 | user `nurmalm`, `/tank/share` |
| Jellyfin | :8096 | VAAPI hw transcode via iGPU |
| qBittorrent | :8080 | webui |
| Sonarr / Radarr / Bazarr | :8989 / :7878 / :6767 | tv / movies / subtitles |
| Prowlarr | :9696 | indexers |
| Syncthing | :8384 | runs as `nurmalm`, sync under `/tank/share/sync` |
| Homepage | :8082 | dashboard with links to everything above |

All media services run under the shared `media` group with `UMask 0002`
so hardlinks and atomic moves work between qBittorrent and the *arr stack.

## Commands

### Apply changes

```bash
sudo nixos-rebuild switch --flake ~/nixos-config#nix-home
```

### Preview changes without applying

```bash
sudo nixos-rebuild dry-activate --flake ~/nixos-config#nix-home
```

### Update inputs

```bash
nix flake update ~/nixos-config
```

Then rebuild to apply the updated versions.
