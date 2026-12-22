# SPDX-License-Identifier: MPL-2.0
{ config, lib, ... }:
let
  builder = config.nix.linux-builder;
  directory = lib.escapeShellArg builder.workingDirectory;
in
{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # nix-darwin removes the working directory before system checks when the builder is off.
  system.activationScripts.preActivation.text = lib.mkIf (!builder.enable) (
    lib.mkBefore ''
      if [[ -e ${directory} || -L ${directory} ]]; then
        echo "Refusing to delete existing Linux builder data. Check nix.linux-builder.workingDirectory." >&2
        exit 1
      fi
    ''
  );

  home-manager = {
    useGlobalPkgs = lib.mkDefault true;
    useUserPackages = lib.mkDefault true;
  };
}
