# SPDX-License-Identifier: MPL-2.0
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) getExe mkDefault;
  webLanguages = [
    "JavaScript"
    "TypeScript"
    "TSX"
    "JSON"
    "JSONC"
    "CSS"
  ];
in
{
  imports = [ ./zed.nix ];

  options.dotfiles.zed.biomeFormatter = lib.mkEnableOption "Biome as the preferred web formatter";

  config.programs.zed-editor.userSettings = {
    lsp = {
      nixd.binary.path = mkDefault (getExe pkgs.nixd);
      biome = {
        binary = {
          path = mkDefault (getExe pkgs.biome);
          arguments = mkDefault [ "lsp-proxy" ];
        };
        settings.require_config_file = mkDefault true;
      };
    };

    languages = {
      Nix.language_servers = mkDefault [
        "nixd"
        "!nil"
      ];
    }
    // lib.genAttrs webLanguages (
      _:
      {
        # Keep the language's type checker alongside Biome.
        language_servers = mkDefault [
          "biome"
          "..."
        ];
      }
      // lib.optionalAttrs config.dotfiles.zed.biomeFormatter {
        formatter.language_server.name = mkDefault "biome";
        prettier.allowed = mkDefault false;
      }
    );
  };
}
