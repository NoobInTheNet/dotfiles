# SPDX-License-Identifier: MPL-2.0
{ self, pkgs }:
let
  host = self.darwinConfigurations.example.extendModules {
    modules = [ { nix.linux-builder.workingDirectory = "builder"; } ];
  };
  preflight = pkgs.writeShellScript "preflight" host.config.system.activationScripts.preActivation.text;
in
assert !host.config.nix.linux-builder.enable;
pkgs.runCommandLocal "builder-state" { } ''
  # Exercise only the pre-activation fragment with disposable state in the build directory.
  ${preflight}
  mkdir builder
  touch builder/data
  if ${preflight} 2>diagnostic; then
    echo "Expected activation to stop before removing builder state" >&2
    exit 1
  fi
  test -f builder/data
  touch "$out"
''
