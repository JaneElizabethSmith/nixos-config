{
  description = "Configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.11";

    nix-flatpak.url = "github:gmodena/nix-flatpak";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake/beta";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    oyui = {
      url = "github:emilien-jegou/oyui";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.rust-overlay.follows = "rust-overlay";
    };

    sonora.url = "github:sonorahq/sonora";

  };

  outputs =
    {
      nixpkgs,
      nixpkgs-stable,
      self,
      ...
    }@inputs:
    let
      username = "nick";
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
      pkgs-stable = import nixpkgs-stable {
        inherit system;
        config.allowUnfree = true;
      };
      lib = nixpkgs.lib;
    in
    {
      nixosConfigurations = {
        desktop = nixpkgs.lib.nixosSystem {
          inherit system;

          modules = [
            {
              nixpkgs.overlays = [
                inputs.rust-overlay.overlays.default
                # Below is temporary fix for failing lutris build
                (_: prev: {
                  openldap = prev.openldap.overrideAttrs { doCheck = !prev.stdenv.hostPlatform.isi686; };
                })
                # Below is temporary fix for failing anytype build
                (final: prev: {
                  tantivy-go = prev.tantivy-go.overrideAttrs (oa: {
                    nativeBuildInputs = oa.nativeBuildInputs ++ [ prev.llvmPackages.llvm ];

                    postInstall = ''
                      llvm-objcopy --remove-section=.llvmbc --remove-section=.llvmcmd $out/lib/libtantivy_go.a
                    '';
                  });
                })
                # Below is temporary fix for failing wechat build
                (_: prev: {
                  wechat = prev.wechat.overrideAttrs (_: {
                    src = prev.fetchurl {
                      url = "https://web.archive.org/web/20261120133510id_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.deb";
                      hash = "sha256-oNuMru6NHmz+CqXOWHECcPjXSpD/SSD1Oj/CKqCVb+k=";
                    };
                  });
                })                
              ];
            }
            ./hosts/desktop
          ];

          specialArgs = {
            host = "desktop";
            inherit
              self
              pkgs-stable
              inputs
              username
              ;
          };
        };
      };
    };
}
