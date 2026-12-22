# SPDX-License-Identifier: MPL-2.0
{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.dotfiles.toolbox.packages = lib.mkOption {
    type = lib.types.listOf lib.types.package;
    description = "Development tools to add to the user profile.";
    default = with pkgs; [
      age
      ast-grep
      gh
      hyperfine
      nix-output-monitor
      prek
      ruff
      shellcheck
      shfmt
      sops
      uv
      yq-go
    ];
  };

  config.home.packages = config.dotfiles.toolbox.packages;
}
