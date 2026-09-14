{ config, ... }:

{
  # ZFS support.
  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs.forceImportRoot = false;

  # nixos-unstable kernel can be ahead of what ZFS supports; pin to a
  # ZFS-compatible kernel to avoid build failures.
  boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;

  # Required by ZFS (host identifier). Derived from /etc/machine-id.
  networking.hostId = "ebc73d0c";

  # Import the data pool at boot.
  boot.zfs.extraPools = [ "tank" ];

  # Periodic integrity check of the mirror.
  services.zfs.autoScrub.enable = true;
}
