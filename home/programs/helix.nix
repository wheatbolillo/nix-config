{
  config,
  pkgs,
  ...
}: {
  home.packages = with pkgs; [
    helix
    ormolu
    alejandra
    statix
    kdePackages.qtdeclarative
  ];
  programs.helix = {
    enable = true;
    settings.theme = "bogster";
    languages.language = [
      {
        name = "haskell";
        formatter = {
          command = "ormolu";
          args = ["--stdin-input-file" "%{buffer_name}"];
        };
        auto-format = true;
      }

      {
        name = "nix";
        language-servers = ["statix"];
        formatter = {command = "alejandra";};
        auto-format = true;
      }
      {
        name = "qml";
        language-servers = ["qmlls"];
        formatter = {command = "qmlformat";};
        auto-format = true;
      }
    ];
    languages.language-server = {
      haskell-language-server.command = "haskell-language-server-wrapper";
      statix.command = "statix";
      qmlls.command = "qmlls";
    };
  };
}
