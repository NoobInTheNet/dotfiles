{
  self,
  pkgs,
  treefmt,
  prose,
}:
{
  host = self.darwinConfigurations.example.system;
  home = import ../tests/home.nix { inherit self pkgs; };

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
