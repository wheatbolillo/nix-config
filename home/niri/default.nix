{pkgs, ...}: {
  home.packages = with pkgs; [niri];
  programs.niri.enable = true;
  wayland.windowManager.niri = {
    enable = true;
    systemd.enable = true;
  };
}
