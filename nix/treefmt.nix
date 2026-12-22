# SPDX-License-Identifier: MPL-2.0
let
  scripts = [
    ".githooks/*"
    "tasks/check/*"
  ];
in
{
  projectRootFile = "flake.nix";

  programs = {
    nixfmt.enable = true;
    deadnix.enable = true;
    statix.enable = true;
    shfmt = {
      enable = true;
      indent_size = 2;
      simplify = true;
    };
    shellcheck.enable = true;
    taplo.enable = true;
    rumdl-check.enable = true;
    rumdl-format.enable = true;
    typos = {
      enable = true;
      autoFix = false;
      hidden = true;
    };
  };

  settings.formatter = {
    shfmt.includes = scripts;
    shellcheck.includes = scripts;
    rumdl-check.options = [ "--no-cache" ];
    rumdl-format.options = [ "--no-cache" ];
  };
}
