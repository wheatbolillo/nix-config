{
  config,
  pkgs,
  ...
}: {
  nix.package = pkgs.lixPackageSets.stable.lix;
  systemd.user.enable = pkgs.stdenv.hostPlatform.isLinux;
  imports = [
    # If you want to use home-manager modules from other flakes (such as nix-colors):
    # inputs.nix-colors.homeManagerModule

    # You can also split up your configuration and import pieces of it here:
    # ./nvim.nix
    ./programs
    ./niri
    ./shell
    ./core.nix
  ];
}
