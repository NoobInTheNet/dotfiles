# SPDX-License-Identifier: MPL-2.0
{
  lib,
  writeShellApplication,
  gitMinimal,
  vale,
}:
let
  policy = lib.fileset.toSource {
    root = ../..;
    fileset = lib.fileset.unions [
      ../../.vale.ini
      ../../.vale
    ];
  };
in
writeShellApplication {
  name = "vale-staged";
  runtimeInputs = [
    gitMinimal
    vale
  ];
  runtimeEnv.VALE_POLICY = "${policy}/.vale.ini";
  passthru = { inherit policy; };
  text = builtins.readFile ./vale-staged.sh;
}
