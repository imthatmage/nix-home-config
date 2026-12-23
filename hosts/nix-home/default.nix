{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/boot.nix
    ../../modules/nixos/networking.nix
    ../../modules/nixos/ssh.nix
    ../../modules/nixos/packages.nix
    ../../modules/nixos/zfs.nix
    ../../modules/nixos/samba.nix
    ../../modules/nixos/syncthing.nix
    ../../modules/nixos/media.nix
    ../../modules/nixos/homepage.nix
    ../../modules/nixos/system.nix
  ];

  # First version of NixOS installed on this machine. Do not change.
  system.stateVersion = "26.05";
}
