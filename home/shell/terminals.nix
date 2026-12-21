{pkgs, ...}:
# terminals
let
  fonty = "JetBrainsMono Nerd Font";
in {
  home.packages = with pkgs; [kitty];
  programs.kitty = {
    enable = true;
    /*
      settings = {
    };
    */
    /*
      font = {
      name = fonty;
    };
    */
    shellIntegration.enableZshIntegration = true;
    enableGitIntegration = false;
  };
}
