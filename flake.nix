{
  description = "Ondrej's macOS configuration with Home-Manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    claude-code.url = "github:sadjow/claude-code-nix";
  };

  outputs = { self, nixpkgs, home-manager, claude-code, ... }:
  let
    system = "aarch64-darwin"; # change if Intel

    pkgs = import nixpkgs {
      inherit system;

      overlays = [
        claude-code.overlays.default
      ];

      config = {
        allowUnfreePredicate = pkg:
          builtins.elem (nixpkgs.lib.getName pkg) [
            "claude-code"
            "vscode"
          ];
      };
    };
  in {
    homeConfigurations.ondrej = home-manager.lib.homeManagerConfiguration {
      inherit pkgs;

      modules = [
        ./home.nix
      ];
    };
  };
}
