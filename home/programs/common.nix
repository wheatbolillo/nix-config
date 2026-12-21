{
  lib,
  pkgs,
  ...
}: {
  home.packages = with pkgs; [
    # archives
    zip
    unzip
    p7zip

    # utils
    # productivity
    obsidian
    #--------
    quickshell
    parted
    kbd
    # cloud native

    # db related
  ];
  programs.obsidian = {
    enable = true;
    cli.enable = true;
  };
}
