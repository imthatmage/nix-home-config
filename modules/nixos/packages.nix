{ pkgs, ... }:

{
  # System-wide CLI tools.
  environment.systemPackages = with pkgs; [
    wget
    neovim
    git
    curl
    fastfetch
  ];
}
