{ config, pkgs, ... }:

{
  # Make Niri appear as a session option in the login manager (GDM)
  services.displayManager.sessionPackages = [
    pkgs.niri
  ];

  # Optional: Set Niri as the default session (commented out)
  # services.xserver.displayManager.defaultSession = "niri";

  # Add useful Wayland tools and portal support
  environment.systemPackages = with pkgs; [
    xdg-utils
    xdg-desktop-portal
    xdg-desktop-portal-wlr
  ];

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-wlr ];
  };
}
