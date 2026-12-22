{
  description = "Qml";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };

  outputs = {nixpkgs, ...}: {
    devShells =
      builtins.mapAttrs (system: pkgs: {
        default = pkgs.mkShell {
          packages = with pkgs; [
            kdePackages.qtdeclarative
          ];
          shellHook = ''
            echo "Welcome to the qml dev shell!"
          '';
        };
      })
      nixpkgs.legacyPackages;
  };
}
