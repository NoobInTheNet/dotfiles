# SPDX-License-Identifier: MPL-2.0
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.dotfiles.audit;
  inherit (config.xdg)
    cacheHome
    configHome
    dataHome
    stateHome
    ;
  home = config.home.homeDirectory + "/";
  relative =
    path:
    !(builtins.hasContext path)
    && builtins.match "[^[:cntrl:]]+" path != null
    && builtins.all (
      part:
      !builtins.elem part [
        ""
        "."
        ".."
      ]
    ) (lib.splitString "/" path);
  scopes = lib.unique (
    [ ".local/bin" ]
    ++ lib.optional pkgs.stdenv.hostPlatform.isDarwin "Library/LaunchAgents"
    ++ builtins.filter relative (
      map (lib.removePrefix home) [
        configHome
        cacheHome
        dataHome
        stateHome
      ]
    )
  );
  entry = lib.types.addCheck lib.types.str (
    path: relative path && builtins.elem (builtins.dirOf path) ([ "." ] ++ scopes)
  );
  managed = map (file: file.target) (lib.attrValues config.home.file);
  audit = pkgs.writeShellApplication {
    name = "home-audit";
    text = ''
      SCOPES=( . ${lib.escapeShellArgs scopes} )
      KNOWN=( ${lib.escapeShellArgs (scopes ++ managed ++ cfg.allow)} )
      REVIEW=( ${lib.escapeShellArgs cfg.review} )
    ''
    + builtins.readFile ./home-audit.sh;
  };
in
{
  options.dotfiles.audit = {
    allow = lib.mkOption {
      type = lib.types.listOf entry;
      default = [ ];
      description = "Exact entries to omit, relative to the home directory.";
    };
    review = lib.mkOption {
      type = lib.types.listOf entry;
      default = [ ];
      description = "Exact entries to keep visible for review.";
    };
  };

  config = {
    assertions = [
      {
        assertion = lib.intersectLists cfg.allow cfg.review == [ ];
        message = "Each home audit entry can be allowed or under review, never both.";
      }
    ];
    home.packages = [ audit ];
  };
}
