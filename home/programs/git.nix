{
  config,
  pkgs,
  ...
}: {
  home.packages = with pkgs; [git];
  programs.git = {
    enable = true;
    settings.user = {
      name = "cagapparatus";
      email = "cagapparatus1247@duck.com";
    };
  };
}
