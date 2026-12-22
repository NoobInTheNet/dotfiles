# SPDX-License-Identifier: MPL-2.0
{ self, pkgs }:
let
  host = self.darwinConfigurations.example.extendModules {
    modules = [
      {
        home-manager.users.example = { config, ... }: {
          imports = [ self.homeModules.home-audit ];
          xdg.cacheHome = "${config.home.homeDirectory}/custom cache";
          xdg.configFile."managed/data".text = "fixture";
          xdg.configFile."quiet/data".text = "fixture";
          dotfiles.audit = {
            allow = [
              "a*"
              "custom cache/keep"
            ];
            review = [ ".config/managed" ];
          };
        };
      }
    ];
  };
  profile = host.config.home-manager.users.example.home.path;
in
pkgs.runCommandLocal "home-audit" { } ''
  export HOME="$TMPDIR/test home"
  mkdir -p "$HOME/.config/managed" "$HOME/.config/quiet" "$HOME/custom cache" outside/bin
  touch "$HOME/a*" "$HOME/custom cache/keep" outside/bin/invisible
  audit=${profile}/bin/home-audit
  "$audit" --strict >report
  test "$(cat report)" = "review .config/managed"
  touch "$HOME/abc" "$HOME/"$'two\nlines' "$HOME/custom cache/file"
  ln -s "$PWD/outside" "$HOME/.local"
  "$audit" >report
  grep -Fx 'unknown abc' report
  grep -Fx 'unknown custom\ cache/file' report
  grep -Fx 'skipped .local/bin' report
  grep -F 'two\nlines' report
  if grep -F invisible report; then exit 1; fi
  status=0
  "$audit" --strict >/dev/null || status=$?
  test "$status" = 1
  test -f "$HOME/abc"
  touch "$out"
''
