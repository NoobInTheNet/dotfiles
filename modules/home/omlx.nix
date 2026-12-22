# SPDX-License-Identifier: MPL-2.0
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.dotfiles.omlx;
in
{
  options.dotfiles.omlx = {
    executable = lib.mkOption {
      type = import ../../lib/runtime-path.nix lib;
      description = "Absolute path to an existing oMLX executable.";
    };
    port = lib.mkOption {
      type = lib.types.port;
      default = 8000;
      description = "Loopback port for local inference.";
    };
  };

  config = {
    assertions = [ (lib.hm.assertions.assertPlatform "homeModules.omlx" pkgs [ "aarch64-darwin" ]) ];
    launchd.agents.omlx = {
      enable = lib.mkDefault true;
      config = {
        ProgramArguments = [
          cfg.executable
          "serve"
          "--host"
          "127.0.0.1"
          "--port"
          (toString cfg.port)
          "--base-path"
          "${config.xdg.stateHome}/omlx"
          "--headless"
        ];
        # launchd expects a decimal file creation mask (octal 077).
        Umask = 63;
        RunAtLoad = lib.mkDefault true;
      };
    };
  };
}
