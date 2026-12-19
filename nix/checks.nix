{
  self,
  pkgs,
  treefmt,
  prose,
}:
let
  example = self.darwinConfigurations.example;
in
{
  host = example.system;
  home = import ../tests/home.nix { inherit self pkgs; };
  prose-integration = import ../tests/prose.nix { inherit self pkgs; };
  home-audit = import ../tests/home-audit.nix { inherit self pkgs; };
  agents = import ../tests/agents.nix { inherit self pkgs; };
  signing = import ../tests/signing.nix { inherit self pkgs; };
  services = import ../tests/services.nix { inherit self pkgs; };
  builder-state = import ../tests/builder-state.nix { inherit self pkgs; };

  workstation =
    (example.extendModules {
      modules = [
        self.darwinModules.brave
        self.darwinModules.security
        self.darwinModules.preferences
        self.darwinModules.nix
        self.darwinModules.linux-builder
        {
          home-manager.users.${example.config.system.primaryUser} = {
            dotfiles.zed.biomeFormatter = true;
            dotfiles.omlx.executable = "/opt/example/bin/omlx";
            imports = [
              self.homeModules.prose
              self.homeModules.agents
              self.homeModules.omlx
              self.homeModules.searxng
              self.homeModules.toolbox
              self.homeModules.zed-languages
              self.homeModules.home-audit
              self.homeModules.ghostty
            ];
          };
        }
      ];
    }).system;

  treefmt = pkgs.runCommandLocal "format" { nativeBuildInputs = [ treefmt.wrapper ]; } ''
    # Check a writable copy without initializing a Git repository.
    cp -R ${self} source
    chmod -R u+w source
    cd source
    HOME="$TMPDIR" treefmt --ci --walk=filesystem
    touch "$out"
  '';

  prose = pkgs.runCommandLocal "prose" { nativeBuildInputs = [ prose ]; } ''
    cd ${self}
    HOME="$TMPDIR" prose
    touch "$out"
  '';

  decisions = pkgs.runCommandLocal "decisions" { nativeBuildInputs = [ pkgs.rumdl ]; } ''
    cd ${self}
    sh tests/decisions.sh
    touch "$out"
  '';

  workflows =
    pkgs.runCommandLocal "workflows"
      {
        nativeBuildInputs = [
          pkgs.actionlint
          pkgs.zizmor
          pkgs.shellcheck
        ];
      }
      ''
        cd ${self}
        actionlint .github/workflows/*.yml
        zizmor --offline --pedantic .github/workflows/*.yml
        touch "$out"
      '';

  privacy = pkgs.runCommandLocal "privacy" { nativeBuildInputs = [ pkgs.gitleaks ]; } ''
    cd ${self}
    gitleaks dir --redact --no-banner .
    touch "$out"
  '';
}
