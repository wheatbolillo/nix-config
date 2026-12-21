{
  config,
  pkgs,
  ...
}: {
  # inherit (a) x y;
  # x = a.x; y = a.y;
  nixpkgs.overlays = [
    (final: prev: {
      inherit
        (prev.lixPackageSets.stable)
        nixpkgs-review
        nix-eval-jobs
        nix-fast-build
        colmena
        ;
    })
  ];
  nixpkgs.config.allowUnfree = true;
  home.enableNixpkgsReleaseCheck = true;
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
