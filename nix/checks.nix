# SPDX-License-Identifier: MPL-2.0
{
  self,
  pkgs,
  treefmt,
  prose,
}:
{
  host = self.darwinConfigurations.example.system;
  workstation = self.darwinConfigurations.showcase.system;
  home = import ../tests/home.nix { inherit self pkgs; };
  prose-integration = import ../tests/prose.nix { inherit self pkgs; };
  home-audit = import ../tests/home-audit.nix { inherit self pkgs; };
  agents = import ../tests/agents.nix { inherit self pkgs; };
  signing = import ../tests/signing.nix { inherit self pkgs; };
  services = import ../tests/services.nix { inherit self pkgs; };
  messages = import ../tests/messages.nix { inherit self pkgs; };
  builder-state = import ../tests/builder-state.nix { inherit self pkgs; };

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

  licenses = pkgs.runCommandLocal "licenses" { nativeBuildInputs = [ pkgs.reuse ]; } ''
    cd ${self}
    reuse lint
    # GitHub reads the first copy and REUSE requires the second.
    cmp LICENSE LICENSES/MPL-2.0.txt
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
