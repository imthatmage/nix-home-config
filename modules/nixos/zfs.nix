{ pkgs, ... }:

{
  # ZFS support.
  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs.forceImportRoot = false;

  # Pin an LTS kernel that ZFS supports. Non-LTS kernels can outpace ZFS
  # support and break rebuilds; the old latestCompatibleLinuxPackages is
  # deprecated and no longer guarantees compatibility.
  boot.kernelPackages = pkgs.linuxPackages_6_12;

  # Required by ZFS (host identifier). Derived from /etc/machine-id.
  networking.hostId = "ebc73d0c";

  # Import the data pool at boot.
  boot.zfs.extraPools = [ "tank" ];

  # Periodic integrity check of the mirror.
  services.zfs.autoScrub.enable = true;
}
