{
  description = "A simple NixOS flake";

  inputs = {
    # NixOS official package source, using the nixos-26.05 branch here
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      # The `follows` keyword in inputs is used for inheritance.
      # Here, `inputs.nixpkgs` of home-manager is kept consistent with
      # the `inputs.nixpkgs` of the current flake,
      # to avoid problems caused by different versions of nixpkgs.
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    # home-manager, used for managing user configuration
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    sops-nix,
    ...
  } @ inputs: {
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
    # Please replace my-nixos with your hostname
    nixosConfigurations.alecs-computer = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./hosts/lenovodesktop/configuration.nix
        # make home-manager as a module of nixos
        # so that home-manager configuration will be deployed automatically when executing `nixos-rebuild switch`
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            extraSpecialArgs = inputs // {username = "alecr";};
            users.alecr = import ./home/home.nix;
            sharedModules = [inputs.sops-nix.homeManagerModules.sops];
          };

          /*
          home-manager.users.alecr = {
          sops = {
            age.keyFile = "/home/user/.age-key.txt"; # must have no password!
            # It's also possible to use a ssh key, but only when it has no password:
            #age.sshKeyPaths = [ "/home/user/path-to-ssh-key" ];
            defaultSopsFile = ./secrets.yaml;
            secrets.test = {
              # sopsFile = ./secrets.yml.enc; # optionally define per-secret files

              # %r gets replaced with a runtime directory, use %% to specify a '%'
              # sign. Runtime dir is $XDG_RUNTIME_DIR on linux and $(getconf
              # DARWIN_USER_TEMP_DIR) on darwin.
              path = "%r/test.txt";
            };
          };
          */
        }
      ];
      # inherit (a) x y;
      # x = a.x; y = a.y;
    };
  };
}
