{ ... }:

{
  networking.hostName = "nix-home";

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Firewall disabled (LAN home server).
  networking.firewall.enable = false;
}
