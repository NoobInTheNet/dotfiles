# SPDX-License-Identifier: MPL-2.0
{ self, pkgs }:
let
  host = self.darwinConfigurations.example.extendModules {
    modules = [
      {
        home-manager.users.example = {
          imports = [
            self.homeModules.searxng
            self.homeModules.omlx
          ];
          dotfiles.omlx = {
            executable = "/opt/test tools/omlx";
            port = 9000;
          };
          dotfiles.searxng.port = 9888;
        };
      }
    ];
  };
  agents = host.config.home-manager.users.example.launchd.agents;
  args = agents.searxng.config.ProgramArguments;
  probe = pkgs.writeShellScript "inspect-launch" ''
    set -eu
    test "$1" = "--listen=127.0.0.1:9888"
    test "$2" = "searx.webapp:app"
    test "$#" = 2
    test "$SEARXNG_SETTINGS_PATH" = "$PWD/settings.yml"
    test -z "''${SEARXNG_DEBUG-}"
  '';
in
assert agents.omlx.enable && agents.omlx.config.Umask == 63;
assert
  agents.omlx.config.ProgramArguments == [
    "/opt/test tools/omlx"
    "serve"
    "--host"
    "127.0.0.1"
    "--port"
    "9000"
    "--base-path"
    "${host.config.home-manager.users.example.xdg.stateHome}/omlx"
    "--headless"
  ];
assert agents.searxng.enable && builtins.elem "9888" args;
pkgs.runCommandLocal "services" { nativeBuildInputs = [ pkgs.yq-go ]; } ''
  export HOME="$TMPDIR"
  state="$HOME/search state"
  start=${builtins.head args}
  test -x ${pkgs.lib.last args}
  for run in 1 2; do
    SEARXNG_DEBUG=1 "$start" "$state" ${builtins.elemAt args 2} ${probe}
    test "$(stat -c %a "$state")" = 700
    test "$(stat -c %a "$state/settings.yml")" = 600
    yq -e '.server.method == "POST" and .server.port == 9888 and
      .server.public_instance == false and (.server.secret_key | test("^[a-f0-9]{64}$"))' "$state/settings.yml" >/dev/null
  done
  ln -s "$state" linked
  if "$start" "$PWD/linked" 9888 ${probe}; then exit 1; fi
  touch "$out"
''
