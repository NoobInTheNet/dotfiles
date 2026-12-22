# SPDX-License-Identifier: MPL-2.0
{
  description = "An Apple Silicon workstation with nix-darwin and Home Manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.11";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nix-darwin,
      home-manager,
      treefmt-nix,
    }:
    let
      system = "aarch64-darwin";
      pkgs = nixpkgs.legacyPackages.${system};
      gitTools = with pkgs; [
        gitMinimal
        gitleaks
        cocogitto
      ];
      proseTools = [
        pkgs.vale
        pkgs.lychee
      ];
      gate = pkgs.writeShellApplication {
        name = "check";
        runtimeInputs = gitTools;
        text = builtins.readFile ./tasks/check/gate;
      };
      prose = pkgs.writeShellApplication {
        name = "prose";
        runtimeInputs = proseTools;
        text = builtins.readFile ./tasks/check/prose;
      };
      treefmt = (treefmt-nix.lib.evalModule pkgs ./nix/treefmt.nix).config.build;
    in
    {
      darwinModules = {
        core.imports = [
          home-manager.darwinModules.home-manager
          ./modules/darwin/core.nix
        ];
        brave = ./modules/darwin/brave.nix;
        security = ./modules/darwin/security.nix;
        preferences = ./modules/darwin/preferences.nix;
        nix = ./modules/darwin/nix.nix;
        linux-builder = ./modules/darwin/linux-builder.nix;
      };

      homeModules = {
        home-audit = ./modules/home/home-audit.nix;
        zed-languages = ./modules/home/zed-languages.nix;
        toolbox = ./modules/home/toolbox.nix;
        omlx = ./modules/home/omlx.nix;
        searxng = ./modules/home/searxng.nix;
        ssh-signing = ./modules/home/ssh-signing.nix;
        agents = ./modules/home/agents.nix;
        prose = ./modules/home/prose.nix;
        shell = ./modules/home/shell.nix;
        git = ./modules/home/git.nix;
        direnv = ./modules/home/direnv.nix;
        xdg = ./modules/home/xdg.nix;
        ghostty = ./modules/home/ghostty.nix;
        zed = ./modules/home/zed.nix;
        default.imports = [
          self.homeModules.shell
          self.homeModules.git
          self.homeModules.direnv
          self.homeModules.xdg
        ];
      };

      darwinConfigurations.example = nix-darwin.lib.darwinSystem {
        specialArgs.dotfiles = self;
        modules = [
          self.darwinModules.core
          ./hosts/example.nix
        ];
      };

      darwinConfigurations.showcase = self.darwinConfigurations.example.extendModules {
        modules = [ ./hosts/showcase.nix ];
      };

      packages.${system}.vale-staged = pkgs.callPackage ./pkgs/vale-staged/package.nix { };

      apps.${system} = {
        check = {
          type = "app";
          program = nixpkgs.lib.getExe gate;
          meta.description = "Check the Git checkout and build the flake checks";
        };
        prose = {
          type = "app";
          program = nixpkgs.lib.getExe prose;
          meta.description = "Check Markdown prose and local links";
        };
      };

      checks.${system} = import ./nix/checks.nix {
        inherit
          self
          pkgs
          treefmt
          prose
          ;
      };

      devShells.${system}.default = pkgs.mkShell {
        inputsFrom = [
          treefmt.devShell
          self.checks.${system}.workflows
        ];
        packages = gitTools ++ proseTools;
      };

      formatter.${system} = treefmt.wrapper;
    };
}
