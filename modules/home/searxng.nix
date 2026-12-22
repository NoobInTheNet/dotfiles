# SPDX-License-Identifier: MPL-2.0
{
  config,
  lib,
  pkgs,
  ...
}:
let
  # The packaged searxng-run starts Flask's development server.
  server = pkgs.python3.withPackages (ps: [
    ps.waitress
    pkgs.searxng
  ]);
  start = pkgs.writeShellApplication {
    name = "start-searxng";
    runtimeInputs = [
      pkgs.coreutils
      pkgs.openssl
    ];
    text = builtins.readFile ./searxng.sh;
  };
in
{
  options.dotfiles.searxng.port = lib.mkOption {
    type = lib.types.port;
    default = 8888;
    description = "Loopback port for local search.";
  };

  config = {
    assertions = [ (lib.hm.assertions.assertPlatform "homeModules.searxng" pkgs lib.platforms.darwin) ];
    launchd.agents.searxng = {
      enable = lib.mkDefault true;
      config = {
        ProgramArguments = [
          (lib.getExe start)
          "${config.xdg.stateHome}/searxng"
          (toString config.dotfiles.searxng.port)
          "${server}/bin/waitress-serve"
        ];
        RunAtLoad = lib.mkDefault true;
      };
    };
  };
}
