# SPDX-License-Identifier: MPL-2.0
{ self, pkgs }:
let
  host = self.darwinConfigurations.example.extendModules {
    modules = [
      {
        home-manager.users.example = {
          imports = [ self.homeModules.prose ];
          dotfiles.prose.commitMessages = true;
        };
      }
    ];
  };
  profile = host.config.home-manager.users.example.home.activationPackage;
in
pkgs.runCommandLocal "prose-integration"
  {
    nativeBuildInputs = [
      pkgs.gitMinimal
      self.packages.aarch64-darwin.vale-staged
    ];
  }
  ''
    export HOME="$TMPDIR"
    export GIT_CONFIG_GLOBAL=${profile}/home-files/.config/git/config
    git init -q
    printf 'Review the the tool.\n' > 'a draft.md'
    git add 'a draft.md'
    printf 'Run Gitleaks.\n' > 'a draft.md'
    status=0
    mkdir nested
    (cd nested && vale-staged) >lint || status=$?
    test "$status" = 1
    grep -q 'a draft.md:1:.*Vale.Repetition' lint
    git add 'a draft.md'
    printf 'Missspelld.\n' > 'a draft.md'
    vale-staged
    git mv 'a draft.md' renamed.md
    vale-staged
    printf 'Review the the tool.\n' >message
    git hook run commit-msg -- message >feedback 2>&1
    grep -q 'Vale.Repetition' feedback
    touch "$out"
  ''
