{ pkgs, ... }:

{
  # Time zone.
  time.timeZone = "Europe/Moscow";

  # Keyboard layout (X11 keymap, also used by console).
  services.xserver.xkb.layout = "us";
  services.xserver.xkb.options = "eurosign:e,caps:escape";

  # User account.
  users.users.nurmalm = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable 'sudo' for the user.
    packages = with pkgs; [
      tree
    ];
  };
}
